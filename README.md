# sip-ack-timeout-doctor

[![ci](https://github.com/AhmedElbashier/sip-ack-timeout-doctor/actions/workflows/ci.yml/badge.svg)](https://github.com/AhmedElbashier/sip-ack-timeout-doctor/actions/workflows/ci.yml)

Your SIP call connects, both sides talk, and **at exactly 32 seconds it hangs up**. Feed this tool the SIP trace and it tells you why.

The 32 seconds is not random. RFC 3261 section 13.3.1.4: the UAS keeps re-sending its `200 OK` until an `ACK` arrives, at an interval that starts at T1 and doubles up to T2. If it retransmits for 64*T1 without an ACK, the session SHOULD be terminated with a BYE. With the defaults (T1 = 500 ms, T2 = 4 s, RFC 3261 Table 4) that is 64 x 0.5 s = **32 s**.

So the real question is: *where did the ACK go?* This small, dependency-free TypeScript CLI reads a text SIP trace, groups it by Call-ID, finds 2xx responses that were retransmitted with no matching ACK, lays them against the RFC timer schedule, and names the likely cause.

![terminal output for trace 02](docs/terminal-02.png)

## What it checks

| Code | Severity | What it means |
|---|---|---|
| `SCHEDULE_MATCHES` / `SCHEDULE_DEVIATES` | info / warn | 200 OK send times vs the RFC 3261 13.3.1.4 schedule (0, 0.5, 1.5, 3.5, 7.5, 11.5 ... 31.5 s for the defaults) |
| `T1_NON_DEFAULT` | info | the first retransmission gap is not 500 ms; T1 is inferred from it (or pass `--t1`) |
| `RETRANSMIT_WINDOW_EXHAUSTED` | error | the 2xx was re-sent for the whole 64*T1 window |
| `BYE_AT_64T1` / `BYE_FROM_UAS` | error | the UAS hung up 64*T1 after answering (the 32-second drop), or at another time with no ACK |
| `ACK_OK` / `ACK_LATE` | ok | a matching ACK arrived (late = after some retransmissions; the call survives) |
| `ACK_MISSING` | error | no ACK for this 2xx anywhere in the trace |
| `ACK_MISMATCH` | error | ACKs were sent but don't match the dialog: wrong CSeq number (RFC 3261 13.2.2.4), missing/wrong To tag or From tag (12.2.1.1) |
| `ACK_CALL_ID_MISMATCH` | error | an ACK with this dialog's tags and CSeq but another Call-ID (a B2BUA mixing up its legs) |
| `CONTACT_UNROUTABLE_NO_RR` | error | 200 OK `Contact` is RFC 1918 private, RFC 6598 CGNAT (100.64.0.0/10), loopback or link-local (IPv6 too: `fc00::/7` unique local, `fe80::/10`, `::1`, and IPv4-mapped `::ffff:a.b.c.d` is judged by its IPv4 address), and there is no `Record-Route`. The remote target is the Contact (12.1.2); with an empty route set it becomes the ACK's Request-URI (12.2.1.1) |
| `CONTACT_UNROUTABLE_WITH_RR` | info | same Contact, but a proxy Record-Routes: the proxy must reach the UAS |
| `CONTACT_NOT_SOURCE` | warn | no proxy, and the 200 OK came from a different IP than its Contact: a NAT hint (IP literals are compared by value, so `[2001:DB8:0::50]` and `2001:db8::50`, or `::ffff:192.0.2.50` and `192.0.2.50`, count as the same host) |
| `ACK_TO_UNROUTABLE` | error | the trace shows the UAC sending the ACK to that unreachable address |
| `PROXY_NOT_RECORD_ROUTING` | warn | the INVITE crossed a proxy (Via count) but nobody Record-Routed, so the ACK and BYE bypass it (16.6 step 4) |
| `RECORD_ROUTE_NO_LR` | error / warn | a `Record-Route` URI without `;lr` (16.6 step 4 says it MUST have it). If it's the UAC's first hop, the ACK is strict-routed: Request-URI = the proxy, remote target appended to Route (12.2.1.1). Works only if the proxy rewrites it back (16.4) |
| `TRANSPORT_MISMATCH` | error | the dialog runs over UDP but the Contact says `;transport=tcp` (or tls). RFC 3263 4.1: that transport SHOULD be used for the ACK |
| `ACK_LOST_IN_PATH` / `ACK_NOT_ABSORBED` | error / warn | a correct ACK leaves after every 200 OK, yet the 200 OK keeps coming: NAT binding, SIP ALG or firewall (or the routing finding above) |

## Usage

Node 22.18+ (runs `.ts` directly via Node's built-in type stripping, no build step).

```bash
git clone https://github.com/AhmedElbashier/sip-ack-timeout-doctor && cd sip-ack-timeout-doctor
npm ci           # dev deps for typecheck only; the CLI has zero runtime dependencies
npm test         # 18 tests, node:test
node src/cli.ts traces/02-private-contact-no-rr.sip
node src/cli.ts traces/*.sip --json
node src/cli.ts my-trace.txt --t1 1000      # if your stack runs a non-default T1
```

Exit code is `2` when any `error` finding exists.

Sample output (trace 02, callee behind NAT with a private Contact and no Record-Route):

```
== traces/02-private-contact-no-rr.sip  (26 SIP messages, 1 answered INVITE)
  Call-ID 02-private-contact@198.51.100.10  CSeq 1  To tag b2
  Contact <sip:bob@192.168.1.20:5060>  Record-Route (none)
  200 OK at  0.0 0.5 1.5 3.5 7.5 11.5 15.5 19.5 23.5 27.5 31.5 s  | ACK 0.4 ms  | UAS BYE 32.0 s
  expected   0.0 0.5 1.5 3.5 7.5 11.5 15.5 19.5 23.5 27.5 31.5 s  (T1 500 ms, T2 4 s, 64*T1 = 32 s)
    INFO  SCHEDULE_MATCHES            11 transmissions of the 200 OK at 0.0, 0.5, 1.5, 3.5, 7.5, 11.5, 15.5, 19.5, 23.5, 27.5, 31.5 s match RFC 3261 13.3.1.4 (start at T1 = 500 ms, double up to T2 = 4 s).
    ERROR RETRANSMIT_WINDOW_EXHAUSTED The 200 OK was retransmitted for the whole 64*T1 window (11 sends, last at 31.5 s of 32 s). RFC 3261 13.3.1.4: after 64*T1 without an ACK the session SHOULD be terminated with a BYE.
    ERROR BYE_AT_64T1                 The UAS sent BYE 32.01 s after its first 200 OK: that is 64*T1 = 32 s. This is the "call drops at exactly 32 seconds" pattern.
    ERROR CONTACT_UNROUTABLE_NO_RR    200 OK Contact <sip:bob@192.168.1.20:5060> is an RFC 1918 private address and there is no Record-Route. The UAC's remote target is that Contact (RFC 3261 12.1.2) and with an empty route set it becomes the ACK's Request-URI and destination (12.2.1.1). Fix: the UAS advertises a reachable address, or an SBC/proxy Record-Routes and fixes up the Contact.
    ERROR ACK_TO_UNROUTABLE           The UAC does send a matching ACK, but to 192.168.1.20:5060 (an RFC 1918 private address), taken from the 200 OK Contact. Nobody outside that network can reach it.
  Diagnosis:
    -> 200 OK sent 11 time(s) over 31.5 s; the RFC 3261 schedule has 11 sends in 64*T1 = 32 s (T1 500 ms, T2 4 s).
    -> UAS hung up 32.01 s after answering (= 64*T1).
    -> Likely cause: CONTACT_UNROUTABLE_NO_RR.
```

### Input format

ngrep/sngrep-style text: SIP messages separated by a line of `---`, each optionally preceded by a capture line

```
U 2026/11/29 10:00:03.000000 192.0.2.50:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
...
```

(`U`/`T`/`S` = UDP/TCP/TLS, optional). Timing and src/dst come from those lines; without them the tool still checks ACK matching and the routing headers, but cannot draw the timeline. Lines starting with `#` before a message are comments. LF or CRLF. Compact header names (`i:`, `m:`, `t:` ...) are understood.

If the capture point sees the 200 OK twice (a proxy: in from the UAS, out to the UAC), only the flow closest to the UAS is counted.

### Library

```ts
import { analyzeTrace, expectedSchedule } from './src/analyze.ts';
expectedSchedule();            // [0, 500, 1500, 3500, 7500, 11500, 15500, 19500, 23500, 27500, 31500]
const { calls } = analyzeTrace(text);
// calls[0] = { callId, okTimes, ackStatus: 'missing' | 'mismatch' | 'not-absorbed' | 'acked' | 'late-ack', findings, verdict, ... }
```

## The timeline

![2xx retransmission timeline ending in a BYE at 64*T1](docs/ack-timeout-timeline.png)

## The sample traces are synthetic

Every file in [`traces/`](traces) is generated by [`scripts/gen-traces.ts`](scripts/gen-traces.ts) for this repo. None was captured from a real network. Public-side addresses are RFC 5737 documentation ranges (`192.0.2.0/24`, `198.51.100.0/24`, `203.0.113.0/24`); "inside" addresses are RFC 1918 (`192.168.1.20`) and RFC 6598 (`100.64.12.7`); domains are `example.com` / `example.net`.

| Trace | Scenario | Likely cause reported |
|---|---|---|
| `01-clean-record-route.sip` | proxy Record-Routes with `;lr`, ACK follows the route set | looks correct (`ACK_OK`) |
| `02-private-contact-no-rr.sip` | callee behind NAT, Contact 192.168.1.20, no Record-Route, BYE at 32 s | `CONTACT_UNROUTABLE_NO_RR` |
| `03-cgnat-contact-proxy-no-rr.sip` | captured on a proxy that forwards but doesn't Record-Route; Contact in 100.64.0.0/10 | `CONTACT_UNROUTABLE_NO_RR` (+ `PROXY_NOT_RECORD_ROUTING`) |
| `04-record-route-missing-lr.sip` | `Record-Route: <sip:203.0.113.5>` without `;lr`, strict-routed ACK | `RECORD_ROUTE_NO_LR` |
| `05-contact-transport-tcp.sip` | UDP dialog, Contact `;transport=tcp` | `TRANSPORT_MISMATCH` |
| `06-ack-cseq-and-to-tag-mismatch.sip` | after a 401 challenge the INVITE is CSeq 2; the ACK reuses CSeq 1 and drops the To tag | `ACK_MISMATCH` |
| `07-ack-lost-in-path.sip` | everything correct, ACK sent every time, still lost | `ACK_LOST_IN_PATH` |
| `08-ack-wrong-call-id.sip` | ACK carries the other leg's Call-ID | `ACK_CALL_ID_MISMATCH` |

Full output of one run (8 traces, 7 timed-out calls, 23 error / 2 warn / 7 info / 1 ok findings): [`docs/demo-output.txt`](docs/demo-output.txt). Test run: [`docs/test-output.txt`](docs/test-output.txt).

## Limits

It reads what is in the trace. A capture taken at one point can't prove where a packet died beyond that point: "no ACK seen" at a proxy means "no ACK *through this proxy*". It doesn't follow RFC 3263 DNS resolution, doesn't parse TCP/TLS connection failures, and doesn't know your SBC's NAT tricks. Use it to decide where to capture next (usually: at the UAS, and on both sides of the NAT).

## License

MIT. By [Ahmed Elbashier](https://github.com/AhmedElbashier) · [portfolio](https://ahmedelbashier-portfolio.netlify.app/)
