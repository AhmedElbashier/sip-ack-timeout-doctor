import { test } from 'node:test';
import assert from 'node:assert/strict';
import { parseCaptureLine, parseTrace, parseUri, splitList, tagOf, cseqOf, headerValues } from '../src/sip.ts';

test('capture line: ngrep style with transport letter and microseconds', () => {
  const p = parseCaptureLine('U 2026/11/29 10:00:01.500250 192.0.2.1:5060 -> 198.51.100.2:5060')!;
  assert.equal(p.transport, 'UDP');
  assert.equal(p.time! - Date.UTC(2026, 10, 29, 10, 0, 1), 500.25);
  assert.deepEqual([p.src, p.dst], ['192.0.2.1:5060', '198.51.100.2:5060']);
  assert.equal(parseCaptureLine('T 2026-11-29 10:00:00 192.0.2.1:5060 -> 192.0.2.2:5060')!.transport, 'TCP');
  assert.equal(parseCaptureLine('INVITE sip:a@b SIP/2.0'), null);
});

test('parseTrace: --- separators, comments, CRLF and compact headers', () => {
  const t = '# synthetic\r\nINVITE sip:b@192.0.2.2 SIP/2.0\r\ni: abc\r\nf: <sip:a@x>;tag=1\r\nCSeq: 7 INVITE\r\n\r\n---\r\nSIP/2.0 200 OK\r\ni: abc\r\nt: <sip:b@x>;tag=2\r\n\r\n';
  const m = parseTrace(t);
  assert.equal(m.length, 2);
  assert.equal(m[0].method, 'INVITE');
  assert.deepEqual(cseqOf(m[0]), { num: 7, method: 'INVITE' });
  assert.equal(m[1].status, 200);
  assert.equal(tagOf(m[1].headers.find((h) => h.name === 'to')!.value), '2');
});

test('parseUri: params, port, name-addr, flags like ;lr', () => {
  const u = parseUri('"Bob" <sip:bob@192.168.1.20:5070;transport=tcp;ob>;expires=60')!;
  assert.deepEqual([u.user, u.host, u.port, u.params.transport, u.params.ob], ['bob', '192.168.1.20', 5070, 'tcp', true]);
  assert.equal(parseUri('<sip:203.0.113.5;lr>')!.params.lr, true);
  assert.equal(parseUri('<sip:203.0.113.5>')!.params.lr, undefined);
});

test('Record-Route lists split on commas outside <> only; tags ignore URI params', () => {
  assert.deepEqual(splitList('<sip:p1;lr>, <sip:p2;lr;x="a,b">'), ['<sip:p1;lr>', '<sip:p2;lr;x="a,b">']);
  const [m] = parseTrace('SIP/2.0 200 OK\nRecord-Route: <sip:p1;lr>, <sip:p2;lr>\nRecord-Route: <sip:p3;lr>\n\n');
  assert.equal(headerValues(m, 'record-route').length, 3);
  assert.equal(tagOf('<sip:bob@x;tag=fake>;tag=real'), 'real');
  assert.equal(tagOf('<sip:bob@x>'), undefined);
});
