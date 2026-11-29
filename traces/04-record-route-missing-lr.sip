# SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
# Captured at the caller. The proxy's Record-Route has no ;lr (RFC 3261 16.6 step 4 says it MUST).
# The caller therefore treats it as a strict router (12.2.1.1): Request-URI = sip:203.0.113.5, remote
# target appended to Route. In this scenario the proxy does not apply the 16.4 rewrite, so the ACK dies there.
U 2026/11/29 10:00:00.000000 198.51.100.10:5060 -> 203.0.113.5:5060
INVITE sip:bob@example.net SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-04-rr--1
From: "Alice" <sip:alice@example.com>;tag=a-04-r
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 INVITE
Max-Forwards: 70
To: <sip:bob@example.net>
Contact: <sip:alice@198.51.100.10:5060>
Content-Type: application/sdp
Content-Length: 122

v=0
o=- 1 1 IN IP4 198.51.100.10
s=-
c=IN IP4 198.51.100.10
t=0 0
m=audio 40000 RTP/AVP 0
a=rtpmap:0 PCMU/8000
a=sendrecv
---
U 2026/11/29 10:00:02.800000 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-04-rr--1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-04-r
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 INVITE
Record-Route: <sip:203.0.113.5>
To: <sip:bob@example.net>;tag=b4
Contact: <sip:bob@192.0.2.20:5060>
Allow: INVITE, ACK, CANCEL, BYE, OPTIONS
Content-Type: application/sdp
Content-Length: 118

v=0
o=- 1 1 IN IP4 192.0.2.200
s=-
c=IN IP4 192.0.2.200
t=0 0
m=audio 30000 RTP/AVP 0
a=rtpmap:0 PCMU/8000
a=sendrecv
---
U 2026/11/29 10:00:02.800400 198.51.100.10:5060 -> 203.0.113.5:5060
ACK sip:203.0.113.5 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-04-rr-
Max-Forwards: 70
Route: <sip:bob@192.0.2.20:5060>
From: "Alice" <sip:alice@example.com>;tag=a-04-r
To: <sip:bob@example.net>;tag=b4
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:03.303200 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-04-rr--1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-04-r
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 INVITE
Record-Route: <sip:203.0.113.5>
To: <sip:bob@example.net>;tag=b4
Contact: <sip:bob@192.0.2.20:5060>
Allow: INVITE, ACK, CANCEL, BYE, OPTIONS
Content-Type: application/sdp
Content-Length: 118

v=0
o=- 1 1 IN IP4 192.0.2.200
s=-
c=IN IP4 192.0.2.200
t=0 0
m=audio 30000 RTP/AVP 0
a=rtpmap:0 PCMU/8000
a=sendrecv
---
U 2026/11/29 10:00:03.303600 198.51.100.10:5060 -> 203.0.113.5:5060
ACK sip:203.0.113.5 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-04-rr-
Max-Forwards: 70
Route: <sip:bob@192.0.2.20:5060>
From: "Alice" <sip:alice@example.com>;tag=a-04-r
To: <sip:bob@example.net>;tag=b4
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:04.304100 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-04-rr--1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-04-r
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 INVITE
Record-Route: <sip:203.0.113.5>
To: <sip:bob@example.net>;tag=b4
Contact: <sip:bob@192.0.2.20:5060>
Allow: INVITE, ACK, CANCEL, BYE, OPTIONS
Content-Type: application/sdp
Content-Length: 118

v=0
o=- 1 1 IN IP4 192.0.2.200
s=-
c=IN IP4 192.0.2.200
t=0 0
m=audio 30000 RTP/AVP 0
a=rtpmap:0 PCMU/8000
a=sendrecv
---
U 2026/11/29 10:00:04.304500 198.51.100.10:5060 -> 203.0.113.5:5060
ACK sip:203.0.113.5 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-04-rr-
Max-Forwards: 70
Route: <sip:bob@192.0.2.20:5060>
From: "Alice" <sip:alice@example.com>;tag=a-04-r
To: <sip:bob@example.net>;tag=b4
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:06.302700 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-04-rr--1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-04-r
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 INVITE
Record-Route: <sip:203.0.113.5>
To: <sip:bob@example.net>;tag=b4
Contact: <sip:bob@192.0.2.20:5060>
Allow: INVITE, ACK, CANCEL, BYE, OPTIONS
Content-Type: application/sdp
Content-Length: 118

v=0
o=- 1 1 IN IP4 192.0.2.200
s=-
c=IN IP4 192.0.2.200
t=0 0
m=audio 30000 RTP/AVP 0
a=rtpmap:0 PCMU/8000
a=sendrecv
---
U 2026/11/29 10:00:06.303100 198.51.100.10:5060 -> 203.0.113.5:5060
ACK sip:203.0.113.5 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-04-rr-
Max-Forwards: 70
Route: <sip:bob@192.0.2.20:5060>
From: "Alice" <sip:alice@example.com>;tag=a-04-r
To: <sip:bob@example.net>;tag=b4
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:10.305500 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-04-rr--1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-04-r
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 INVITE
Record-Route: <sip:203.0.113.5>
To: <sip:bob@example.net>;tag=b4
Contact: <sip:bob@192.0.2.20:5060>
Allow: INVITE, ACK, CANCEL, BYE, OPTIONS
Content-Type: application/sdp
Content-Length: 118

v=0
o=- 1 1 IN IP4 192.0.2.200
s=-
c=IN IP4 192.0.2.200
t=0 0
m=audio 30000 RTP/AVP 0
a=rtpmap:0 PCMU/8000
a=sendrecv
---
U 2026/11/29 10:00:10.305900 198.51.100.10:5060 -> 203.0.113.5:5060
ACK sip:203.0.113.5 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-04-rr-
Max-Forwards: 70
Route: <sip:bob@192.0.2.20:5060>
From: "Alice" <sip:alice@example.com>;tag=a-04-r
To: <sip:bob@example.net>;tag=b4
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:14.303900 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-04-rr--1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-04-r
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 INVITE
Record-Route: <sip:203.0.113.5>
To: <sip:bob@example.net>;tag=b4
Contact: <sip:bob@192.0.2.20:5060>
Allow: INVITE, ACK, CANCEL, BYE, OPTIONS
Content-Type: application/sdp
Content-Length: 118

v=0
o=- 1 1 IN IP4 192.0.2.200
s=-
c=IN IP4 192.0.2.200
t=0 0
m=audio 30000 RTP/AVP 0
a=rtpmap:0 PCMU/8000
a=sendrecv
---
U 2026/11/29 10:00:14.304300 198.51.100.10:5060 -> 203.0.113.5:5060
ACK sip:203.0.113.5 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-04-rr-
Max-Forwards: 70
Route: <sip:bob@192.0.2.20:5060>
From: "Alice" <sip:alice@example.com>;tag=a-04-r
To: <sip:bob@example.net>;tag=b4
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:18.306300 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-04-rr--1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-04-r
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 INVITE
Record-Route: <sip:203.0.113.5>
To: <sip:bob@example.net>;tag=b4
Contact: <sip:bob@192.0.2.20:5060>
Allow: INVITE, ACK, CANCEL, BYE, OPTIONS
Content-Type: application/sdp
Content-Length: 118

v=0
o=- 1 1 IN IP4 192.0.2.200
s=-
c=IN IP4 192.0.2.200
t=0 0
m=audio 30000 RTP/AVP 0
a=rtpmap:0 PCMU/8000
a=sendrecv
---
U 2026/11/29 10:00:18.306700 198.51.100.10:5060 -> 203.0.113.5:5060
ACK sip:203.0.113.5 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-04-rr-
Max-Forwards: 70
Route: <sip:bob@192.0.2.20:5060>
From: "Alice" <sip:alice@example.com>;tag=a-04-r
To: <sip:bob@example.net>;tag=b4
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:22.304400 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-04-rr--1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-04-r
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 INVITE
Record-Route: <sip:203.0.113.5>
To: <sip:bob@example.net>;tag=b4
Contact: <sip:bob@192.0.2.20:5060>
Allow: INVITE, ACK, CANCEL, BYE, OPTIONS
Content-Type: application/sdp
Content-Length: 118

v=0
o=- 1 1 IN IP4 192.0.2.200
s=-
c=IN IP4 192.0.2.200
t=0 0
m=audio 30000 RTP/AVP 0
a=rtpmap:0 PCMU/8000
a=sendrecv
---
U 2026/11/29 10:00:22.304800 198.51.100.10:5060 -> 203.0.113.5:5060
ACK sip:203.0.113.5 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-04-rr-
Max-Forwards: 70
Route: <sip:bob@192.0.2.20:5060>
From: "Alice" <sip:alice@example.com>;tag=a-04-r
To: <sip:bob@example.net>;tag=b4
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:26.302100 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-04-rr--1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-04-r
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 INVITE
Record-Route: <sip:203.0.113.5>
To: <sip:bob@example.net>;tag=b4
Contact: <sip:bob@192.0.2.20:5060>
Allow: INVITE, ACK, CANCEL, BYE, OPTIONS
Content-Type: application/sdp
Content-Length: 118

v=0
o=- 1 1 IN IP4 192.0.2.200
s=-
c=IN IP4 192.0.2.200
t=0 0
m=audio 30000 RTP/AVP 0
a=rtpmap:0 PCMU/8000
a=sendrecv
---
U 2026/11/29 10:00:26.302500 198.51.100.10:5060 -> 203.0.113.5:5060
ACK sip:203.0.113.5 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-04-rr-
Max-Forwards: 70
Route: <sip:bob@192.0.2.20:5060>
From: "Alice" <sip:alice@example.com>;tag=a-04-r
To: <sip:bob@example.net>;tag=b4
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:30.305000 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-04-rr--1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-04-r
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 INVITE
Record-Route: <sip:203.0.113.5>
To: <sip:bob@example.net>;tag=b4
Contact: <sip:bob@192.0.2.20:5060>
Allow: INVITE, ACK, CANCEL, BYE, OPTIONS
Content-Type: application/sdp
Content-Length: 118

v=0
o=- 1 1 IN IP4 192.0.2.200
s=-
c=IN IP4 192.0.2.200
t=0 0
m=audio 30000 RTP/AVP 0
a=rtpmap:0 PCMU/8000
a=sendrecv
---
U 2026/11/29 10:00:30.305400 198.51.100.10:5060 -> 203.0.113.5:5060
ACK sip:203.0.113.5 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-04-rr-
Max-Forwards: 70
Route: <sip:bob@192.0.2.20:5060>
From: "Alice" <sip:alice@example.com>;tag=a-04-r
To: <sip:bob@example.net>;tag=b4
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:34.303600 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-04-rr--1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-04-r
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 INVITE
Record-Route: <sip:203.0.113.5>
To: <sip:bob@example.net>;tag=b4
Contact: <sip:bob@192.0.2.20:5060>
Allow: INVITE, ACK, CANCEL, BYE, OPTIONS
Content-Type: application/sdp
Content-Length: 118

v=0
o=- 1 1 IN IP4 192.0.2.200
s=-
c=IN IP4 192.0.2.200
t=0 0
m=audio 30000 RTP/AVP 0
a=rtpmap:0 PCMU/8000
a=sendrecv
---
U 2026/11/29 10:00:34.304000 198.51.100.10:5060 -> 203.0.113.5:5060
ACK sip:203.0.113.5 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-04-rr-
Max-Forwards: 70
Route: <sip:bob@192.0.2.20:5060>
From: "Alice" <sip:alice@example.com>;tag=a-04-r
To: <sip:bob@example.net>;tag=b4
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:34.809100 203.0.113.5:5060 -> 198.51.100.10:5060
BYE sip:alice@198.51.100.10:5060 SIP/2.0
Via: SIP/2.0/UDP 203.0.113.5:5060;branch=z9hG4bK-bye-04-rr-
Max-Forwards: 70
From: <sip:bob@example.net>;tag=b4
To: "Alice" <sip:alice@example.com>;tag=a-04-r
Call-ID: 04-rr-no-lr@198.51.100.10
CSeq: 1 BYE
Content-Length: 0
