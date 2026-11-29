// Writes the SYNTHETIC traces in traces/. Every address is from RFC 5737 (documentation),
// RFC 1918 (private) or RFC 6598 (shared/CGNAT) space. Nothing here was captured from a real network.
// usage: node scripts/gen-traces.ts
import { writeFileSync } from 'node:fs';

const BASE = Date.UTC(2026, 10, 29, 10, 0, 0);
const stamp = (ms: number) => {
  const d = new Date(BASE + Math.floor(ms));
  const p = (n: number, w = 2) => String(n).padStart(w, '0');
  const us = Math.round((ms - Math.floor(ms)) * 1000) + d.getUTCMilliseconds() * 1000;
  return `${d.getUTCFullYear()}/${p(d.getUTCMonth() + 1)}/${p(d.getUTCDate())} ${p(d.getUTCHours())}:${p(d.getUTCMinutes())}:${p(d.getUTCSeconds())}.${p(us, 6)}`;
};
type Msg = { t: number; src: string; dst: string; proto?: 'U' | 'T'; text: string };
const write = (file: string, comment: string, msgs: Msg[]) => {
  const blocks = msgs.sort((a, b) => a.t - b.t).map((m) => `${m.proto ?? 'U'} ${stamp(m.t)} ${m.src} -> ${m.dst}\n${m.text.trim()}\n`);
  writeFileSync(new URL(`../traces/${file}`, import.meta.url), comment.trim().split('\n').map((l) => `# ${l}`).join('\n') + '\n' + blocks.join('---\n'));
};

// RFC 3261 13.3.1.4: 2xx retransmitted at T1, 2*T1, ... capped at T2, for 64*T1.
const schedule = (t1 = 500, t2 = 4000) => {
  const out = [0];
  for (let t = 0, iv = t1; (t += iv) < 64 * t1; iv = Math.min(iv * 2, t2)) out.push(t);
  return out;
};
const jitter = (i: number) => [0, 3.2, 4.1, 2.7, 5.5, 3.9, 6.3, 4.4, 2.1, 5.0, 3.6][i % 11];

const sdp = (ip: string, port: number) => `v=0
o=- 1 1 IN IP4 ${ip}
s=-
c=IN IP4 ${ip}
t=0 0
m=audio ${port} RTP/AVP 0
a=rtpmap:0 PCMU/8000
a=sendrecv`;
const withBody = (head: string, body = '') => `${head.trim()}\nContent-Length: ${body ? body.length + 1 : 0}\n\n${body}`;

const UAC = '198.51.100.10:5060';
const callerHdrs = (callId: string, cseq: number, via: string) => `Via: SIP/2.0/UDP ${via};branch=z9hG4bK-${callId.slice(0, 6)}-${cseq}
From: "Alice" <sip:alice@example.com>;tag=a-${callId.slice(0, 4)}
Call-ID: ${callId}
CSeq: ${cseq} INVITE`;

interface Scenario {
  callId: string; ruri: string; to: string; toTag: string;
  contact: string; recordRoute?: string; viaExtra?: string; okSrc: string; okDst?: string;
}
const invite = (s: Scenario, cseq = 1, extra = '') => withBody(`INVITE ${s.ruri} SIP/2.0
${callerHdrs(s.callId, cseq, UAC)}
Max-Forwards: 70
To: <${s.to}>
Contact: <sip:alice@198.51.100.10:5060>
${extra}Content-Type: application/sdp`, sdp('198.51.100.10', 40000));
const ok = (s: Scenario, cseq = 1) => withBody(`SIP/2.0 200 OK
${s.viaExtra ? s.viaExtra + '\n' : ''}${callerHdrs(s.callId, cseq, UAC).replace(/^Via: (.*)$/m, 'Via: $1;received=198.51.100.10;rport=5060')}
${s.recordRoute ? `Record-Route: ${s.recordRoute}\n` : ''}To: <${s.to}>;tag=${s.toTag}
Contact: ${s.contact}
Allow: INVITE, ACK, CANCEL, BYE, OPTIONS
Content-Type: application/sdp`, sdp('192.0.2.200', 30000));
const ack = (s: Scenario, ruri: string, opts: { cseq?: number; toTag?: string | null; callId?: string; route?: string } = {}) => withBody(`ACK ${ruri} SIP/2.0
Via: SIP/2.0/UDP ${UAC};branch=z9hG4bK-ack-${(opts.callId ?? s.callId).slice(0, 6)}
Max-Forwards: 70
${opts.route ? `Route: ${opts.route}\n` : ''}From: "Alice" <sip:alice@example.com>;tag=a-${s.callId.slice(0, 4)}
To: <${s.to}>${opts.toTag === null ? '' : `;tag=${opts.toTag ?? s.toTag}`}
Call-ID: ${opts.callId ?? s.callId}
CSeq: ${opts.cseq ?? 1} ACK`);
const byeFromUas = (s: Scenario, via: string) => withBody(`BYE sip:alice@198.51.100.10:5060 SIP/2.0
Via: SIP/2.0/UDP ${via};branch=z9hG4bK-bye-${s.callId.slice(0, 6)}
Max-Forwards: 70
From: <${s.to}>;tag=${s.toTag}
To: "Alice" <sip:alice@example.com>;tag=a-${s.callId.slice(0, 4)}
Call-ID: ${s.callId}
CSeq: 1 BYE`);
const byeOk = (s: Scenario, via: string) => withBody(`SIP/2.0 200 OK
Via: SIP/2.0/UDP ${via};branch=z9hG4bK-bye-${s.callId.slice(0, 6)}
From: <${s.to}>;tag=${s.toTag}
To: "Alice" <sip:alice@example.com>;tag=a-${s.callId.slice(0, 4)}
Call-ID: ${s.callId}
CSeq: 1 BYE`);
const ringing = (s: Scenario) => ok(s).replace('SIP/2.0 200 OK', 'SIP/2.0 180 Ringing').replace(/Content-Type[\s\S]*$/, 'Content-Length: 0\n');

/** 2xx retransmitted for 64*T1, ACK (if any) re-sent for every 2xx, BYE from the UAS at 64*T1. */
function failing(s: Scenario, t0: number, ackFor: ((i: number) => Msg | null) | null, bye: Msg | null): Msg[] {
  const out: Msg[] = [];
  schedule().forEach((t, i) => {
    out.push({ t: t0 + t + jitter(i), src: s.okSrc, dst: s.okDst ?? UAC, text: ok(s) });
    const a = ackFor?.(i);
    if (a) out.push({ ...a, t: t0 + t + jitter(i) + 0.4 });
  });
  if (bye) out.push(bye);
  return out;
}

// 01: proxy Record-Routes with ;lr, ACK follows the route set. Clean.
{
  const s: Scenario = { callId: '01-clean-rr@198.51.100.10', ruri: 'sip:bob@example.net', to: 'sip:bob@example.net', toTag: 'b1',
    contact: '<sip:bob@192.0.2.20:5060>', recordRoute: '<sip:203.0.113.5;lr>', okSrc: '203.0.113.5:5060', viaExtra: undefined };
  write('01-clean-record-route.sip', `SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
Captured at the caller (198.51.100.10). The proxy 203.0.113.5 Record-Routes with ;lr, the
ACK carries Route: <sip:203.0.113.5;lr> and the callee's Contact as Request-URI. One 200 OK, one ACK.`, [
    { t: 0, src: UAC, dst: '203.0.113.5:5060', text: invite(s) },
    { t: 180, src: '203.0.113.5:5060', dst: UAC, text: ringing(s) },
    { t: 4200, src: '203.0.113.5:5060', dst: UAC, text: ok(s) },
    { t: 4231.5, src: UAC, dst: '203.0.113.5:5060', text: ack(s, 'sip:bob@192.0.2.20:5060', { route: '<sip:203.0.113.5;lr>' }) },
  ]);
}

// 02: callee behind NAT, private Contact, no Record-Route. ACK goes to 192.168.1.20.
{
  const s: Scenario = { callId: '02-private-contact@198.51.100.10', ruri: 'sip:bob@192.0.2.50', to: 'sip:bob@192.0.2.50', toTag: 'b2',
    contact: '<sip:bob@192.168.1.20:5060>', okSrc: '192.0.2.50:5060' };
  write('02-private-contact-no-rr.sip', `SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
Captured at the caller. The callee sits behind a NAT (public 192.0.2.50) and puts its LAN address
192.168.1.20 in the 200 OK Contact. No proxy, no Record-Route, so the caller sends every ACK to
192.168.1.20 (RFC 3261 12.1.2 + 12.2.1.1). The callee never sees one, retransmits the 200 OK for
64*T1 = 32 s and then sends BYE.`, [
    { t: 0, src: UAC, dst: '192.0.2.50:5060', text: invite(s) },
    { t: 210, src: '192.0.2.50:5060', dst: UAC, text: ringing(s) },
    ...failing(s, 3000, (i) => ({ t: 0, src: UAC, dst: '192.168.1.20:5060', text: ack(s, 'sip:bob@192.168.1.20:5060') }),
      { t: 3000 + 32000 + 6.8, src: '192.0.2.50:5060', dst: UAC, text: byeFromUas(s, '192.168.1.20:5060') }),
    { t: 3000 + 32000 + 7.9, src: UAC, dst: '192.0.2.50:5060', text: byeOk(s, '192.168.1.20:5060') },
  ]);
}

// 03: seen on a proxy that does NOT Record-Route; callee Contact is CGNAT (100.64.0.0/10).
{
  const proxyVia = 'Via: SIP/2.0/UDP 203.0.113.5:5060;branch=z9hG4bK-px03';
  const s: Scenario = { callId: '03-cgnat-no-rr@198.51.100.10', ruri: 'sip:bob@example.net', to: 'sip:bob@example.net', toTag: 'b3',
    contact: '<sip:bob@100.64.12.7:5060>', okSrc: '192.0.2.60:5060', okDst: '203.0.113.5:5060', viaExtra: proxyVia };
  const sOut: Scenario = { ...s, okSrc: '203.0.113.5:5060', okDst: UAC, viaExtra: undefined };
  const inv = invite(s);
  const fwd = inv.replace(/^Via:/m, `${proxyVia}\nVia:`).replace('Max-Forwards: 70', 'Max-Forwards: 69').replace('INVITE sip:bob@example.net', 'INVITE sip:bob@192.0.2.60:5060');
  write('03-cgnat-contact-proxy-no-rr.sip', `SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
Captured on the proxy 203.0.113.5. It forwards the INVITE to the callee (mobile, behind carrier-grade
NAT, public 192.0.2.60) but does not add Record-Route. The 200 OK Contact is 100.64.12.7 (RFC 6598
shared address space). The ACK bypasses the proxy and is never seen here; the 200 OK keeps coming.`, [
    { t: 0, src: UAC, dst: '203.0.113.5:5060', text: inv },
    { t: 1.2, src: '203.0.113.5:5060', dst: '192.0.2.60:5060', text: fwd },
    ...failing(s, 2500, null, null),
    ...failing(sOut, 2500.6, null, null),
  ]);
}

// 04: Record-Route without ;lr. The caller strict-routes the ACK; this proxy does not fix it up.
{
  const s: Scenario = { callId: '04-rr-no-lr@198.51.100.10', ruri: 'sip:bob@example.net', to: 'sip:bob@example.net', toTag: 'b4',
    contact: '<sip:bob@192.0.2.20:5060>', recordRoute: '<sip:203.0.113.5>', okSrc: '203.0.113.5:5060' };
  write('04-record-route-missing-lr.sip', `SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
Captured at the caller. The proxy's Record-Route has no ;lr (RFC 3261 16.6 step 4 says it MUST).
The caller therefore treats it as a strict router (12.2.1.1): Request-URI = sip:203.0.113.5, remote
target appended to Route. In this scenario the proxy does not apply the 16.4 rewrite, so the ACK dies there.`, [
    { t: 0, src: UAC, dst: '203.0.113.5:5060', text: invite(s) },
    ...failing(s, 2800, () => ({ t: 0, src: UAC, dst: '203.0.113.5:5060', text: ack(s, 'sip:203.0.113.5', { route: '<sip:bob@192.0.2.20:5060>' }) }),
      { t: 2800 + 32000 + 9.1, src: '203.0.113.5:5060', dst: UAC, text: byeFromUas(s, '203.0.113.5:5060') }),
  ]);
}

// 05: INVITE over UDP, 200 OK Contact says ;transport=tcp.
{
  const s: Scenario = { callId: '05-transport-tcp@198.51.100.10', ruri: 'sip:bob@192.0.2.20', to: 'sip:bob@192.0.2.20', toTag: 'b5',
    contact: '<sip:bob@192.0.2.20:5060;transport=tcp>', okSrc: '192.0.2.20:5060' };
  write('05-contact-transport-tcp.sip', `SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
Captured at the caller, UDP only. The callee answers over UDP but its Contact says ;transport=tcp.
RFC 3263 4.1: a transport parameter in the URI SHOULD be used, so the caller tries TCP for the ACK.
Nothing listens (or the firewall drops it): no SIP ACK appears in this UDP capture.`, [
    { t: 0, src: UAC, dst: '192.0.2.20:5060', text: invite(s) },
    ...failing(s, 1900, null, { t: 1900 + 32000 + 5.2, src: '192.0.2.20:5060', dst: UAC, text: byeFromUas(s, '192.0.2.20:5060') }),
  ]);
}

// 06: ACK reaches the callee but carries the wrong CSeq number and no To tag.
{
  const s: Scenario = { callId: '06-ack-mismatch@198.51.100.10', ruri: 'sip:bob@example.net', to: 'sip:bob@example.net', toTag: 'b6',
    contact: '<sip:bob@192.0.2.20:5060>', okSrc: '192.0.2.20:5060' };
  const challenge = withBody(`SIP/2.0 401 Unauthorized
${callerHdrs(s.callId, 1, UAC)}
To: <${s.to}>;tag=u401
WWW-Authenticate: Digest realm="example.net", nonce="c2ludGhldGlj", algorithm=MD5`);
  write('06-ack-cseq-and-to-tag-mismatch.sip', `SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
Captured at the caller. The first INVITE (CSeq 1) is challenged with 401, the retry is CSeq 2 and is
answered 200 OK. The caller's ACK goes to the right address but reuses CSeq 1 and drops the To tag,
so it matches no dialog (RFC 3261 13.2.2.4: same CSeq number as the INVITE; 12.2.1.1: remote tag in To).`, [
    { t: 0, src: UAC, dst: '192.0.2.20:5060', text: invite(s) },
    { t: 95, src: '192.0.2.20:5060', dst: UAC, text: challenge },
    { t: 96, src: UAC, dst: '192.0.2.20:5060', text: ack(s, s.ruri, { cseq: 1, toTag: 'u401' }) },
    { t: 120, src: UAC, dst: '192.0.2.20:5060', text: invite(s, 2, 'Authorization: Digest username="alice", realm="example.net", nonce="c2ludGhldGlj", uri="sip:bob@example.net", response="00000000000000000000000000000000", algorithm=MD5\n') },
    ...failing({ ...s }, 2600, () => ({ t: 0, src: UAC, dst: '192.0.2.20:5060', text: ack(s, 'sip:bob@192.0.2.20:5060', { cseq: 1, toTag: null }) }),
      { t: 2600 + 32000 + 4.0, src: '192.0.2.20:5060', dst: UAC, text: byeFromUas(s, '192.0.2.20:5060') }),
  ].map((m) => (m.text.startsWith('SIP/2.0 200 OK') ? { ...m, text: m.text.replace('CSeq: 1 INVITE', 'CSeq: 2 INVITE').replace(/-1(\r?\n|;)/, '-2$1') } : m)));
}

// 07: everything in the messages is right; the ACK still never arrives (NAT / SIP ALG / firewall).
{
  const s: Scenario = { callId: '07-ack-lost@198.51.100.10', ruri: 'sip:bob@192.0.2.20', to: 'sip:bob@192.0.2.20', toTag: 'b7',
    contact: '<sip:bob@192.0.2.20:5060>', okSrc: '192.0.2.20:5060' };
  write('07-ack-lost-in-path.sip', `SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
Captured at the caller. Public Contact, correct CSeq, tags and Call-ID; an ACK leaves the caller for
192.0.2.20:5060 after every 200 OK, yet the 200 OK keeps coming and the callee hangs up at 32 s.
The messages are fine; something on the path (a NAT, SIP ALG or firewall) eats the ACK.`, [
    { t: 0, src: UAC, dst: '192.0.2.20:5060', text: invite(s) },
    ...failing(s, 2200, () => ({ t: 0, src: UAC, dst: '192.0.2.20:5060', text: ack(s, 'sip:bob@192.0.2.20:5060') }),
      { t: 2200 + 32000 + 3.3, src: '192.0.2.20:5060', dst: UAC, text: byeFromUas(s, '192.0.2.20:5060') }),
  ]);
}

// 08: a B2BUA bug: the ACK carries a different Call-ID than the INVITE.
{
  const s: Scenario = { callId: '08-callid@198.51.100.10', ruri: 'sip:bob@192.0.2.20', to: 'sip:bob@192.0.2.20', toTag: 'b8',
    contact: '<sip:bob@192.0.2.20:5060>', okSrc: '192.0.2.20:5060' };
  write('08-ack-wrong-call-id.sip', `SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
Captured at the caller side of a B2BUA. The ACK goes to the right place with the right tags and CSeq,
but its Call-ID belongs to the B2BUA's other leg, so the callee cannot match it to the dialog.`, [
    { t: 0, src: UAC, dst: '192.0.2.20:5060', text: invite(s) },
    ...failing(s, 2400, () => ({ t: 0, src: UAC, dst: '192.0.2.20:5060', text: ack(s, 'sip:bob@192.0.2.20:5060', { callId: 'leg-b-7f3a@198.51.100.10' }) }),
      { t: 2400 + 32000 + 2.6, src: '192.0.2.20:5060', dst: UAC, text: byeFromUas(s, '192.0.2.20:5060') }),
  ]);
}
console.log('traces written');
