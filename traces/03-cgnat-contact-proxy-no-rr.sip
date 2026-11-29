# SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
# Captured on the proxy 203.0.113.5. It forwards the INVITE to the callee (mobile, behind carrier-grade
# NAT, public 192.0.2.60) but does not add Record-Route. The 200 OK Contact is 100.64.12.7 (RFC 6598
# shared address space). The ACK bypasses the proxy and is never seen here; the 200 OK keeps coming.
U 2026/11/29 10:00:00.000000 198.51.100.10:5060 -> 203.0.113.5:5060
INVITE sip:bob@example.net SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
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
U 2026/11/29 10:00:00.001200 203.0.113.5:5060 -> 192.0.2.60:5060
INVITE sip:bob@192.0.2.60:5060 SIP/2.0
Via: SIP/2.0/UDP 203.0.113.5:5060;branch=z9hG4bK-px03
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
Max-Forwards: 69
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
U 2026/11/29 10:00:02.500000 192.0.2.60:5060 -> 203.0.113.5:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 203.0.113.5:5060;branch=z9hG4bK-px03
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:02.500600 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:03.003200 192.0.2.60:5060 -> 203.0.113.5:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 203.0.113.5:5060;branch=z9hG4bK-px03
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:03.003800 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:04.004100 192.0.2.60:5060 -> 203.0.113.5:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 203.0.113.5:5060;branch=z9hG4bK-px03
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:04.004700 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:06.002700 192.0.2.60:5060 -> 203.0.113.5:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 203.0.113.5:5060;branch=z9hG4bK-px03
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:06.003300 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:10.005500 192.0.2.60:5060 -> 203.0.113.5:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 203.0.113.5:5060;branch=z9hG4bK-px03
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:10.006100 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:14.003900 192.0.2.60:5060 -> 203.0.113.5:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 203.0.113.5:5060;branch=z9hG4bK-px03
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:14.004500 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:18.006300 192.0.2.60:5060 -> 203.0.113.5:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 203.0.113.5:5060;branch=z9hG4bK-px03
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:18.006900 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:22.004400 192.0.2.60:5060 -> 203.0.113.5:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 203.0.113.5:5060;branch=z9hG4bK-px03
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:22.005000 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:26.002100 192.0.2.60:5060 -> 203.0.113.5:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 203.0.113.5:5060;branch=z9hG4bK-px03
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:26.002700 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:30.005000 192.0.2.60:5060 -> 203.0.113.5:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 203.0.113.5:5060;branch=z9hG4bK-px03
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:30.005600 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:34.003600 192.0.2.60:5060 -> 203.0.113.5:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 203.0.113.5:5060;branch=z9hG4bK-px03
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
U 2026/11/29 10:00:34.004200 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-03-cgn-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-03-c
Call-ID: 03-cgnat-no-rr@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=b3
Contact: <sip:bob@100.64.12.7:5060>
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
