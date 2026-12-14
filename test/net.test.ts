import { test } from 'node:test';
import assert from 'node:assert/strict';
import { scopeOf, unroutable, hostOf, sameHost } from '../src/net.ts';

test('RFC 1918, RFC 6598 CGNAT and friends are unroutable from outside', () => {
  for (const h of ['10.1.2.3', '172.16.0.1', '172.31.255.255', '192.168.1.20', '100.64.0.1', '100.127.255.254', '127.0.0.1', '169.254.1.1']) assert.ok(unroutable(h), h);
  for (const h of ['172.32.0.1', '100.63.255.255', '100.128.0.1', '192.0.2.20', '8.8.8.8', 'pbx.example.com']) assert.ok(!unroutable(h), h);
  assert.equal(scopeOf('100.64.12.7'), 'cgnat');
  assert.equal(scopeOf('198.51.100.10'), 'documentation');
});

test('hostOf strips ports', () => {
  assert.equal(hostOf('192.0.2.1:5060'), '192.0.2.1');
  assert.equal(hostOf('[2001:db8::1]:5060'), '2001:db8::1');
});

test('IPv6 literals: ULA, link-local, loopback and IPv4-mapped are classified, not just "ipv6"', () => {
  for (const h of ['fd12::20', 'FC00:1::5', 'fe80::1%eth0', '::1', '::ffff:192.168.1.20', '::FFFF:100.64.3.4', '0:0:0:0:0:ffff:c0a8:0114']) assert.ok(unroutable(h), h);
  for (const h of ['2a00:1450:4001::200e', '2001:db8::10', '::ffff:198.51.100.10', 'fd12::zz', '1::2::3']) assert.ok(!unroutable(h), h);
  assert.equal(scopeOf('::ffff:100.64.3.4'), 'cgnat');
  assert.equal(scopeOf('2001:db8::10'), 'documentation');
  assert.equal(scopeOf('2a00:1450:4001::200e'), 'ipv6');
});

test('sameHost compares IP literals by value, not spelling', () => {
  assert.ok(sameHost('2001:DB8::10', '2001:db8:0:0:0:0:0:10'));
  assert.ok(sameHost('[2001:db8::10]', '2001:db8::10'));
  assert.ok(sameHost('::ffff:198.51.100.10', '198.51.100.10'));
  assert.ok(sameHost('PBX.example.com', 'pbx.example.com'));
  assert.ok(!sameHost('2001:db8::10', '2001:db8::11'));
  assert.ok(!sameHost(undefined, '192.0.2.1'));
});
