#!/usr/bin/env node
import { readFileSync } from 'node:fs';
import { analyzeTrace, type Severity } from './analyze.ts';

const args = process.argv.slice(2);
const json = args.includes('--json');
const color = !args.includes('--no-color') && (process.stdout.isTTY || args.includes('--color'));
const num = (flag: string) => { const i = args.indexOf(flag); return i >= 0 ? Number(args[i + 1]) : undefined; };
const t1 = num('--t1');
const t2 = num('--t2');
const files = args.filter((a, i) => !a.startsWith('--') && !['--t1', '--t2'].includes(args[i - 1]));
if (!files.length) {
  console.error('usage: sip-ack-timeout-doctor <trace.sip>... [--t1 ms] [--t2 ms] [--json] [--color|--no-color]');
  process.exit(64);
}

const paint = (code: string, s: string) => (color ? `\x1b[${code}m${s}\x1b[0m` : s);
const TAG: Record<Severity, string> = {
  error: paint('1;31', 'ERROR'), warn: paint('33', 'WARN '), info: paint('36', 'INFO '), ok: paint('32', 'OK   '),
};

let worst = 0;
const out: unknown[] = [];
for (const file of files) {
  const { calls, messages } = analyzeTrace(readFileSync(file, 'utf8'), { t1, t2 });
  if (calls.some((c) => c.findings.some((f) => f.severity === 'error'))) worst = 2;
  if (json) { out.push({ file, messages, calls }); continue; }
  console.log(paint('1', `== ${file}`) + `  (${messages} SIP messages, ${calls.length} answered INVITE${calls.length === 1 ? '' : 's'})`);
  for (const c of calls) {
    console.log(`  ${paint('1', 'Call-ID')} ${c.callId}  CSeq ${c.inviteCseq}  To tag ${c.toTag ?? '-'}`);
    console.log(`  Contact <${c.contact?.raw ?? '?'}>  Record-Route ${c.recordRoute.length ? c.recordRoute.join(', ') : '(none)'}`);
    if (c.okTimes.length) {
      const exp = new Set(c.expected.map((t) => Math.round(t / 100)));
      const marks = c.okTimes.map((t) => { const s = (t / 1000).toFixed(1); return exp.has(Math.round(t / 100)) ? s : paint('33', s); });
      console.log(`  200 OK at  ${marks.join(' ')} s${c.ackAt !== undefined ? `  | ACK ${c.ackAt < 1000 ? `${c.ackAt.toFixed(1)} ms` : `${(c.ackAt / 1000).toFixed(3)} s`}` : ''}${c.byeFromUasAt !== undefined ? `  | UAS BYE ${(c.byeFromUasAt / 1000).toFixed(1)} s` : ''}`);
      console.log(`  expected   ${c.expected.map((t) => (t / 1000).toFixed(1)).join(' ')} s  (T1 ${c.t1} ms, T2 ${c.t2 / 1000} s, 64*T1 = ${(64 * c.t1) / 1000} s)`);
    }
    for (const f of c.findings) console.log(`    ${TAG[f.severity]} ${f.code.padEnd(27)} ${f.message}`);
    console.log(paint('1', '  Diagnosis:'));
    for (const v of c.verdict) console.log(`    -> ${v}`);
    console.log();
  }
}
if (json) console.log(JSON.stringify(out, null, 2));
process.exit(worst);
