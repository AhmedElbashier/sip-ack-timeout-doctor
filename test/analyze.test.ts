import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { analyzeTrace, expectedSchedule } from '../src/analyze.ts';

const trace = (f: string, o = {}) => analyzeTrace(readFileSync(new URL(`../traces/${f}`, import.meta.url), 'utf8'), o).calls;
const codes = (c: { findings: { code: string; severity: string }[] }, sev?: string) => c.findings.filter((f) => !sev || f.severity === sev).map((f) => f.code);
const cause = (c: { verdict: string[] }) => /Likely cause: (\w+)/.exec(c.verdict.join(' '))?.[1];

test('RFC 3261 13.3.1.4 schedule: T1=500ms, T2=4s gives 11 sends, last at 31.5 s, inside 64*T1 = 32 s', () => {
  assert.deepEqual(expectedSchedule(), [0, 500, 1500, 3500, 7500, 11500, 15500, 19500, 23500, 27500, 31500]);
  assert.deepEqual(expectedSchedule(1000, 4000), [0, 1000, 3000, 7000, 11000, 15000, 19000, 23000, 27000, 31000, 35000, 39000, 43000, 47000, 51000, 55000, 59000, 63000]);
});

test('01 Record-Route with ;lr and a matching ACK: no errors', () => {
  const [c] = trace('01-clean-record-route.sip');
  assert.equal(c.ackStatus, 'acked');
  assert.deepEqual(codes(c, 'error'), []);
  assert.match(c.verdict.at(-1)!, /Looks correct/);
});

test('02 private Contact, no Record-Route: ACK sent to 192.168.1.20, BYE at 64*T1', () => {
  const [c] = trace('02-private-contact-no-rr.sip');
  assert.equal(c.okTimes.length, 11);
  assert.equal(c.ackStatus, 'not-absorbed');
  assert.ok(codes(c, 'error').includes('ACK_TO_UNROUTABLE'));
  assert.ok(codes(c, 'error').includes('BYE_AT_64T1'));
  assert.ok(Math.abs(c.byeFromUasAt! - 32000) < 50);
  assert.equal(cause(c), 'CONTACT_UNROUTABLE_NO_RR');
});

test('03 seen at a proxy: counts the UAS-side flow once, flags CGNAT Contact and the missing Record-Route', () => {
  const [c] = trace('03-cgnat-contact-proxy-no-rr.sip');
  assert.equal(c.okTimes.length, 11); // the trace holds 22 copies (in and out of the proxy)
  assert.equal(c.ackStatus, 'missing');
  assert.ok(codes(c).includes('PROXY_NOT_RECORD_ROUTING'));
  assert.match(c.findings.find((f) => f.code === 'CONTACT_UNROUTABLE_NO_RR')!.message, /RFC 6598/);
});

test('04 Record-Route without ;lr: the strict-routed ACK is called out', () => {
  const [c] = trace('04-record-route-missing-lr.sip');
  assert.equal(cause(c), 'RECORD_ROUTE_NO_LR');
  assert.match(c.findings.find((f) => f.code === 'RECORD_ROUTE_NO_LR')!.message, /ACK sip:203\.0\.113\.5/);
  assert.ok(!codes(c).includes('ACK_LOST_IN_PATH'));
});

test('05 Contact ;transport=tcp on a UDP dialog', () => {
  const [c] = trace('05-contact-transport-tcp.sip');
  assert.equal(cause(c), 'TRANSPORT_MISMATCH');
  assert.equal(c.ackStatus, 'missing');
});

test('06 ACK with the challenged INVITE\'s CSeq and no To tag is a mismatch, not a match', () => {
  const [c] = trace('06-ack-cseq-and-to-tag-mismatch.sip');
  assert.equal(c.inviteCseq, 2);
  assert.equal(c.ackStatus, 'mismatch');
  const m = c.findings.find((f) => f.code === 'ACK_MISMATCH')!.message;
  assert.match(m, /CSeq 1 \(INVITE was 2/);
  assert.match(m, /no To tag/);
});

test('07 correct ACK that never lands: blamed on the path', () => {
  const [c] = trace('07-ack-lost-in-path.sip');
  assert.equal(cause(c), 'ACK_LOST_IN_PATH');
});

test('08 ACK with another Call-ID is found and named', () => {
  const [c] = trace('08-ack-wrong-call-id.sip');
  assert.equal(cause(c), 'ACK_CALL_ID_MISMATCH');
});

const mini = (opts: { okAt: number[]; ackAt?: number; t1?: number }) => {
  const ts = (ms: number) => { const d = new Date(Date.UTC(2026, 10, 29, 10, 0, 0) + ms); return d.toISOString().replace('T', ' ').replace('Z', '').replace(/-/g, '/'); };
  const ok = (t: number) => `U ${ts(t)} 192.0.2.20:5060 -> 192.0.2.10:5060\nSIP/2.0 200 OK\nVia: SIP/2.0/UDP 192.0.2.10:5060;branch=z9hG4bK1\nFrom: <sip:a@example.com>;tag=A\nTo: <sip:b@example.com>;tag=B\nCall-ID: mini\nCSeq: 1 INVITE\nContact: <sip:b@192.0.2.20>\n\n`;
  const ack = (t: number) => `U ${ts(t)} 192.0.2.10:5060 -> 192.0.2.20:5060\nACK sip:b@192.0.2.20 SIP/2.0\nFrom: <sip:a@example.com>;tag=A\nTo: <sip:b@example.com>;tag=B\nCall-ID: mini\nCSeq: 1 ACK\n\n`;
  const parts = opts.okAt.map((t) => ({ t, s: ok(t) }));
  if (opts.ackAt !== undefined) parts.push({ t: opts.ackAt, s: ack(opts.ackAt) });
  return analyzeTrace(parts.sort((a, b) => a.t - b.t).map((p) => p.s).join('---\n'), { t1: opts.t1 }).calls[0];
};

test('late ACK after two retransmissions: OK, the call survives', () => {
  const c = mini({ okAt: [0, 500, 1500], ackAt: 1520 });
  assert.equal(c.ackStatus, 'late-ack');
  assert.deepEqual(codes(c, 'error'), []);
});

test('non-default T1 is inferred from the first retransmission gap', () => {
  const c = mini({ okAt: [0, 1000, 3000, 7000] });
  assert.equal(c.t1, 1000);
  assert.ok(codes(c).includes('T1_NON_DEFAULT'));
  assert.equal(mini({ okAt: [0, 1000], t1: 500 }).t1, 500);
});

test('gaps that do not follow T1 doubling are flagged (missing packets or odd timers)', () => {
  const c = mini({ okAt: [0, 500, 1500, 9000] });
  assert.ok(codes(c, 'warn').includes('SCHEDULE_DEVIATES'));
});

test('IPv4-mapped and ULA Contacts with no Record-Route are flagged like their IPv4 twins', () => {
  const base = readFileSync(new URL('../traces/02-private-contact-no-rr.sip', import.meta.url), 'utf8');
  for (const addr of ['[::ffff:192.168.1.20]', '[fd12::20]']) {
    const [c] = analyzeTrace(base.replaceAll('192.168.1.20', addr)).calls;
    assert.equal(c.contact?.host, addr.slice(1, -1));
    assert.ok(codes(c, 'error').includes('CONTACT_UNROUTABLE_NO_RR'), addr);
    assert.ok(codes(c, 'error').includes('ACK_TO_UNROUTABLE'), addr);
    assert.equal(cause(c), 'CONTACT_UNROUTABLE_NO_RR');
  }
});

test('a Contact that is the 200 OK source written differently is not CONTACT_NOT_SOURCE', () => {
  const ok = (contact: string) => `U 2026/11/29 10:00:00.000000 [2001:db8::50]:5060 -> [2001:db8::10]:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP [2001:db8::10]:5060;branch=z9hG4bK-v6
From: <sip:alice@example.com>;tag=a1
To: <sip:bob@example.com>;tag=b1
Call-ID: v6-contact@example.com
CSeq: 1 INVITE
Contact: <sip:bob@${contact}:5060>
Content-Length: 0
---
U 2026/11/29 10:00:00.050000 [2001:db8::10]:5060 -> [2001:db8::50]:5060
ACK sip:bob@${contact}:5060 SIP/2.0
Via: SIP/2.0/UDP [2001:db8::10]:5060;branch=z9hG4bK-v6-ack
From: <sip:alice@example.com>;tag=a1
To: <sip:bob@example.com>;tag=b1
Call-ID: v6-contact@example.com
CSeq: 1 ACK
Content-Length: 0
`;
  const [same] = analyzeTrace(ok('[2001:DB8:0::50]')).calls;
  assert.ok(!codes(same).includes('CONTACT_NOT_SOURCE'));
  const [other] = analyzeTrace(ok('[2001:db8::99]')).calls;
  assert.ok(codes(other).includes('CONTACT_NOT_SOURCE'));
});
