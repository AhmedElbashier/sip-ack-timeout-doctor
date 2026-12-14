// Find INVITE dialogs whose 2xx is retransmitted because no matching ACK arrives,
// lay the retransmissions against RFC 3261 timers, and explain the likely cause.
import { cseqOf, header, headerValues, parseTrace, parseUri, tagOf, viaTransport, type SipMessage, type SipUri } from './sip.ts';
import { hostOf, sameHost, scopeOf, unroutable } from './net.ts';

export type Severity = 'error' | 'warn' | 'info' | 'ok';
export interface Finding { severity: Severity; code: string; message: string }
export interface Options { t1?: number; t2?: number }

export type AckStatus = 'acked' | 'late-ack' | 'missing' | 'mismatch' | 'not-absorbed' | 'unknown';

export interface CallReport {
  callId: string;
  inviteCseq: number;
  toTag?: string;
  contact?: SipUri;
  recordRoute: string[];
  okTimes: number[]; // ms, relative to the first 2xx on the flow closest to the UAS
  expected: number[]; // RFC 3261 13.3.1.4 schedule for (t1, t2)
  t1: number;
  t2: number;
  t1Inferred: boolean;
  ackStatus: AckStatus;
  ackAt?: number; // ms after the first 2xx (first matching ACK)
  byeFromUasAt?: number; // ms after the first 2xx
  findings: Finding[];
  verdict: string[];
}

/** Order in which findings are named as "likely cause": root causes before symptoms. */
export const CAUSE_PRIORITY = ['CONTACT_UNROUTABLE_NO_RR', 'TRANSPORT_MISMATCH', 'RECORD_ROUTE_NO_LR', 'ACK_CALL_ID_MISMATCH', 'ACK_MISMATCH',
  'CONTACT_NOT_SOURCE', 'PROXY_NOT_RECORD_ROUTING', 'ACK_TO_UNROUTABLE', 'ACK_LOST_IN_PATH'];

const RFC_T1 = 500;
const RFC_T2 = 4000;

/** RFC 3261 13.3.1.4: the 2xx goes out at 0, then at intervals starting at T1, doubling, capped at T2,
 * for 64*T1. With T1=500 ms, T2=4 s: 0, 0.5, 1.5, 3.5, 7.5, 11.5 ... 31.5 s (11 transmissions). */
export function expectedSchedule(t1 = RFC_T1, t2 = RFC_T2): number[] {
  const out = [0];
  for (let t = 0, iv = t1; (t += iv) < 64 * t1; iv = Math.min(iv * 2, t2)) out.push(t);
  return out;
}

const fmtS = (ms: number) => `${(ms / 1000).toFixed(ms % 1000 === 0 ? 0 : ms < 10000 ? 3 : 2).replace(/\.?0+$/, '') || '0'} s`;
const near = (a: number, b: number, rel = 0.2, abs = 60) => Math.abs(a - b) <= Math.max(abs, b * rel);
const scopeLabel = (host: string) => ({ private: 'an RFC 1918 private address', cgnat: 'RFC 6598 shared (carrier-grade NAT) space', loopback: 'a loopback address', 'link-local': 'a link-local address' } as Record<string, string>)[scopeOf(host)] ?? 'a public address';

export function analyzeTrace(text: string, opts: Options = {}): { calls: CallReport[]; messages: number } {
  const msgs = parseTrace(text);
  const byCall = new Map<string, SipMessage[]>();
  for (const m of msgs) {
    const id = header(m, 'call-id') ?? '(no Call-ID)';
    if (!byCall.has(id)) byCall.set(id, []);
    byCall.get(id)!.push(m);
  }
  const calls: CallReport[] = [];
  for (const [callId, group] of byCall) {
    const r = analyzeCall(callId, group, msgs, opts);
    if (r) calls.push(r);
  }
  return { calls, messages: msgs.length };
}

function analyzeCall(callId: string, group: SipMessage[], all: SipMessage[], opts: Options): CallReport | null {
  const oks = group.filter((m) => !m.isRequest && m.status! >= 200 && m.status! < 300 && cseqOf(m)?.method === 'INVITE');
  if (!oks.length) return null;
  const first = oks[0];
  const cseq = cseqOf(first)!.num;
  const invite = group.find((m) => m.method === 'INVITE' && cseqOf(m)?.num === cseq && !tagOf(header(m, 'to')));
  const toTag = tagOf(header(first, 'to'));
  const fromTag = tagOf(header(first, 'from'));
  // When the capture point sees the 2xx twice (a proxy: in from the UAS, out to the UAC), count the flow closest to the UAS.
  const flow = first.src ? oks.filter((m) => m.src === first.src && m.dst === first.dst && tagOf(header(m, 'to')) === toTag) : oks.filter((m) => tagOf(header(m, 'to')) === toTag);
  const timed = flow.every((m) => m.time !== undefined);
  const t0 = first.time ?? 0;
  const okTimes = timed ? flow.map((m) => m.time! - t0) : [];

  let t1 = opts.t1 ?? RFC_T1;
  let t1Inferred = false;
  const t2 = opts.t2 ?? RFC_T2;
  const f: Finding[] = [];
  if (opts.t1 === undefined && okTimes.length >= 2 && !near(okTimes[1], RFC_T1)) {
    t1 = Math.round(okTimes[1] / 10) * 10;
    t1Inferred = true;
    f.push({ severity: 'info', code: 'T1_NON_DEFAULT', message: `First 2xx retransmission came after ${okTimes[1].toFixed(0)} ms, not T1 = 500 ms (RFC 3261 default). Using T1 = ${t1} ms, so the give-up point is 64*T1 = ${fmtS(64 * t1)}.` });
  }
  const expected = expectedSchedule(t1, t2);
  const window = 64 * t1;

  // ACKs: the matching one has the INVITE's Call-ID, CSeq number, From tag and the 2xx To tag (RFC 3261 13.2.2.4, 12.2.1.1).
  const acks = group.filter((m) => m.method === 'ACK' && (m.time === undefined || first.time === undefined || m.time >= first.time));
  const matches = (a: SipMessage) => cseqOf(a)?.num === cseq && cseqOf(a)?.method === 'ACK' && tagOf(header(a, 'to')) === toTag && tagOf(header(a, 'from')) === fromTag;
  const goodAck = acks.find(matches);
  const after = (m: SipMessage, t?: number) => m.time !== undefined && t !== undefined && m.time > t;
  const contact = parseUri(header(first, 'contact') ?? '') ?? undefined;
  const rr = headerValues(first, 'record-route');
  const bye = group.find((m) => m.method === 'BYE' && tagOf(header(m, 'from')) === toTag);
  const byeFromUasAt = bye?.time !== undefined ? bye.time - t0 : undefined;

  let ackStatus: AckStatus = 'unknown';
  const deferred: Finding[] = [];
  let ackAt: number | undefined;
  if (goodAck) {
    ackAt = goodAck.time !== undefined ? goodAck.time - t0 : undefined;
    const keptComing = flow.some((m) => after(m, goodAck.time));
    if (keptComing || byeFromUasAt !== undefined && byeFromUasAt >= window * 0.95) ackStatus = 'not-absorbed';
    else ackStatus = flow.length > 1 ? 'late-ack' : 'acked';
  } else if (acks.length) {
    ackStatus = 'mismatch';
  } else {
    // Call-ID mismatch: an ACK somewhere else in the trace with this dialog's tags and CSeq.
    const stray = all.find((m) => m.method === 'ACK' && header(m, 'call-id') !== callId && cseqOf(m)?.num === cseq && tagOf(header(m, 'to')) === toTag && tagOf(header(m, 'from')) === fromTag);
    if (stray) {
      ackStatus = 'mismatch';
      deferred.push({ severity: 'error', code: 'ACK_CALL_ID_MISMATCH', message: `An ACK with this dialog's tags and CSeq ${cseq} carries Call-ID "${header(stray, 'call-id')}" instead of "${callId}". The UAS cannot match it to the dialog (RFC 3261 12.2.1.1: the Call-ID of an in-dialog request MUST be the dialog's). Typical of a B2BUA mixing up its two legs.` });
    } else ackStatus = 'missing';
  }
  const problem = ackStatus === 'missing' || ackStatus === 'mismatch' || ackStatus === 'not-absorbed';
  const sev = (s: Severity): Severity => (problem ? s : 'info');

  // --- timeline
  if (timed) {
    const n = okTimes.length;
    const last = okTimes[n - 1];
    if (n > 1) {
      const off = okTimes.slice(1).map((t, i) => [t, expected[i + 1]] as const).filter(([t, e]) => e !== undefined && !near(t, e));
      f.push(off.length
        ? { severity: 'warn', code: 'SCHEDULE_DEVIATES', message: `2xx retransmissions do not follow T1-doubling-to-T2 (RFC 3261 13.3.1.4) at ${off.length} point(s), e.g. at ${fmtS(off[0][0])} vs ${fmtS(off[0][1])} expected. Missing packets in the capture or non-default timers.` }
        : { severity: 'info', code: 'SCHEDULE_MATCHES', message: `${n} transmissions of the 200 OK at ${okTimes.map((t) => (t / 1000).toFixed(1)).join(', ')} s match RFC 3261 13.3.1.4 (start at T1 = ${t1} ms, double up to T2 = ${t2 / 1000} s).` });
    }
    if (problem && n >= expected.length - 1 && last >= window - 2 * t2) {
      f.push({ severity: 'error', code: 'RETRANSMIT_WINDOW_EXHAUSTED', message: `The 200 OK was retransmitted for the whole 64*T1 window (${n} sends, last at ${fmtS(last)} of ${fmtS(window)}). RFC 3261 13.3.1.4: after 64*T1 without an ACK the session SHOULD be terminated with a BYE.` });
    }
    if (byeFromUasAt !== undefined && problem) {
      const matchesWindow = Math.abs(byeFromUasAt - window) <= Math.max(1000, t1);
      f.push({ severity: 'error', code: matchesWindow ? 'BYE_AT_64T1' : 'BYE_FROM_UAS', message: matchesWindow
        ? `The UAS sent BYE ${fmtS(byeFromUasAt)} after its first 200 OK: that is 64*T1 = ${fmtS(window)}. This is the "call drops at exactly 32 seconds" pattern.`
        : `The UAS sent BYE ${fmtS(byeFromUasAt)} after its first 200 OK while no matching ACK had arrived.` });
    }
  }

  // --- ACK status
  f.push(...deferred);
  if (ackStatus === 'acked' || ackStatus === 'late-ack') {
    f.push({ severity: 'ok', code: ackStatus === 'acked' ? 'ACK_OK' : 'ACK_LATE', message: ackStatus === 'acked'
      ? `Matching ACK (CSeq ${cseq} ACK, To tag ${toTag})${ackAt !== undefined ? ` ${ackAt.toFixed(0)} ms after the 200 OK` : ''}. Dialog confirmed.`
      : `Matching ACK arrived${ackAt !== undefined ? ` ${fmtS(ackAt)} after the first 200 OK` : ''}, after ${flow.length - 1} retransmission(s). The first ACK(s) were probably lost; the call survives.` });
  } else if (ackStatus === 'missing') {
    f.push({ severity: 'error', code: 'ACK_MISSING', message: `No ACK for this 2xx anywhere in the trace. If the capture is at or near the UAC, the UAC sent it elsewhere (see the routing findings); if it is at a proxy, the ACK bypassed the proxy.` });
  } else if (ackStatus === 'mismatch' && acks.length) {
    const a = acks[acks.length - 1];
    const diffs: string[] = [];
    const ac = cseqOf(a);
    if (ac?.num !== cseq) diffs.push(`CSeq ${ac?.num} (INVITE was ${cseq}; RFC 3261 13.2.2.4: the ACK's CSeq number MUST be the INVITE's)`);
    if (ac && ac.method !== 'ACK') diffs.push(`CSeq method ${ac.method}`);
    const at = tagOf(header(a, 'to'));
    if (at !== toTag) diffs.push(at ? `To tag ${at} (2xx To tag is ${toTag})` : `no To tag (the 2xx To tag is ${toTag}; RFC 3261 12.2.1.1: in-dialog requests carry the remote tag)`);
    if (tagOf(header(a, 'from')) !== fromTag) diffs.push(`From tag ${tagOf(header(a, 'from'))} (dialog's is ${fromTag})`);
    f.push({ severity: 'error', code: 'ACK_MISMATCH', message: `${acks.length} ACK(s) seen, none matches the dialog: ${diffs.join('; ')}. The UAS treats them as stray requests and keeps retransmitting.` });
  }

  // --- likely causes from the 2xx itself
  const ackToRuri = goodAck ?? acks[acks.length - 1];
  if (contact) {
    const host = contact.host;
    if (unroutable(host) && !rr.length) {
      f.push({ severity: sev('error'), code: 'CONTACT_UNROUTABLE_NO_RR', message: `200 OK Contact <${contact.raw}> is ${scopeLabel(host)} and there is no Record-Route. The UAC's remote target is that Contact (RFC 3261 12.1.2) and with an empty route set it becomes the ACK's Request-URI and destination (12.2.1.1). Fix: the UAS advertises a reachable address, or an SBC/proxy Record-Routes and fixes up the Contact.` });
    } else if (unroutable(host)) {
      f.push({ severity: 'info', code: 'CONTACT_UNROUTABLE_WITH_RR', message: `200 OK Contact <${contact.raw}> is ${scopeLabel(host)}, but Record-Route is present, so the ACK goes to the proxy first. That proxy must still reach the UAS (NAT-aware Contact handling or reusing the INVITE's flow).` });
    } else if (first.src && contact && scopeOf(host) !== 'hostname' && !sameHost(hostOf(first.src), host) && !rr.length && (!invite || headerValues(invite, 'via').length <= 1) && headerValues(first, 'via').length <= 1) {
      f.push({ severity: sev('warn'), code: 'CONTACT_NOT_SOURCE', message: `200 OK came from ${hostOf(first.src)} but its Contact is ${host}. With no Record-Route the ACK goes to ${host}; if that is the inside of a NAT, it never arrives.` });
    }
    const tp = typeof contact.params.transport === 'string' ? contact.params.transport.toUpperCase() : undefined;
    const used = first.transport ?? viaTransport(first);
    if (tp && used && tp !== used) {
      f.push({ severity: rr.length ? 'info' : sev('error'), code: 'TRANSPORT_MISMATCH', message: `The 200 OK arrived over ${used} but its Contact says ;transport=${tp.toLowerCase()}. RFC 3263 4.1: a transport parameter in the URI SHOULD be used, so the UAC sends the ACK over ${tp}${rr.length ? ' (to the Record-Route proxy here, so check what that proxy does)' : ''}. If the UAS (or its NAT/firewall) does not accept ${tp} on that address, the ACK never arrives.` });
    }
  }
  const viaHops = Math.max(invite ? headerValues(invite, 'via').length : 0, headerValues(first, 'via').length);
  if (!rr.length && viaHops > 1) {
    f.push({ severity: sev('warn'), code: 'PROXY_NOT_RECORD_ROUTING', message: `The INVITE crossed ${viaHops - 1} proxy hop(s) (Via count ${viaHops}) but the 200 OK has no Record-Route, so the proxy is off the dialog path. The ACK (and BYE) go end-to-end straight to the Contact (RFC 3261 16.6 step 4: a proxy that wants to stay on the path MUST insert Record-Route).` });
  }
  const noLr = rr.filter((v) => { const u = parseUri(v); return u && u.params.lr === undefined; });
  if (noLr.length) {
    const routeSet = [...rr].reverse();
    const firstHop = parseUri(routeSet[0]);
    const strictHop = firstHop && firstHop.params.lr === undefined;
    let msg = `Record-Route ${noLr.join(', ')} has no ;lr (RFC 3261 16.6 step 4: the URI a proxy places in Record-Route MUST contain lr).`;
    if (strictHop) msg += ` The UAC's first route-set hop is then a strict router: the Request-URI becomes ${firstHop.raw} and the remote target moves to the end of Route (12.2.1.1). That only works if the proxy rewrites it back (16.4).`;
    if (ackToRuri?.requestUri && strictHop && ackToRuri.requestUri.includes(firstHop.host)) msg += ` The ACK in the trace is strict-routed: "ACK ${ackToRuri.requestUri}".`;
    f.push({ severity: sev(strictHop ? 'error' : 'warn'), code: 'RECORD_ROUTE_NO_LR', message: msg });
  }

  // --- the ACK is sent and matches, yet the UAS never absorbs it
  if (ackStatus === 'not-absorbed') {
    const dst = hostOf(goodAck!.dst);
    const okSrc = hostOf(first.src);
    const explained = f.some((x) => ['RECORD_ROUTE_NO_LR', 'TRANSPORT_MISMATCH', 'CONTACT_UNROUTABLE_NO_RR', 'CONTACT_NOT_SOURCE'].includes(x.code) && x.severity !== 'info');
    if (dst && unroutable(dst)) {
      f.push({ severity: 'error', code: 'ACK_TO_UNROUTABLE', message: `The UAC does send a matching ACK, but to ${goodAck!.dst} (${scopeLabel(dst)}), taken from the 200 OK Contact. Nobody outside that network can reach it.` });
    } else if (explained) {
      f.push({ severity: 'warn', code: 'ACK_NOT_ABSORBED', message: `A matching ACK leaves for ${goodAck!.dst ?? 'the next hop'} after each 200 OK, but the 200 OK keeps coming: the ACK does not reach the UAS. See the routing finding above for why.` });
    } else {
      f.push({ severity: 'error', code: 'ACK_LOST_IN_PATH', message: `A matching ACK leaves for ${goodAck!.dst ?? 'the UAS'} after each 200 OK, but the 200 OK keeps coming, so the UAS never gets it. The messages look right: suspect the path (NAT binding, SIP ALG rewriting or dropping it, firewall)${okSrc && dst && !sameHost(okSrc, dst) ? `, and note the 200 OK came from ${okSrc} while the ACK goes to ${dst}` : ''}.` });
    }
  }

  // --- verdict
  const v: string[] = [];
  if (timed) v.push(`200 OK sent ${okTimes.length} time(s) over ${fmtS(okTimes.at(-1)!)}; the RFC 3261 schedule has ${expected.length} sends in 64*T1 = ${fmtS(window)} (T1 ${t1} ms, T2 ${t2 / 1000} s).`);
  if (ackStatus === 'acked' || ackStatus === 'late-ack') v.push('ACK matched the dialog: no 64*T1 timeout. Looks correct.');
  else {
    if (byeFromUasAt !== undefined) v.push(`UAS hung up ${fmtS(byeFromUasAt)} after answering${Math.abs(byeFromUasAt - window) <= Math.max(1000, t1) ? ' (= 64*T1)' : ''}.`);
    const cause = CAUSE_PRIORITY.map((code) => f.find((x) => x.code === code && x.severity !== 'info')).find(Boolean);
    v.push(cause ? `Likely cause: ${cause.code}.` : 'No ACK reached the UAS; the trace does not show why. Capture at the UAS and at the UAC side of any NAT.');
  }
  return { callId, inviteCseq: cseq, toTag, contact, recordRoute: rr, okTimes, expected, t1, t2, t1Inferred, ackStatus, ackAt, byeFromUasAt, findings: f, verdict: v };
}
