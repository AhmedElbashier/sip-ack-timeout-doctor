# SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
# Captured at the caller (198.51.100.10). The proxy 203.0.113.5 Record-Routes with ;lr, the
# ACK carries Route: <sip:203.0.113.5;lr> and the callee's Contact as Request-URI. One 200 OK, one ACK.
U 2026/11/29 10:00:00.000000 198.51.100.10:5060 -> 203.0.113.5:5060
INVITE sip:bob@example.net SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-01-cle-1
From: "Alice" <sip:alice@example.com>;tag=a-01-c
Call-ID: 01-clean-rr@198.51.100.10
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
U 2026/11/29 10:00:00.180000 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 180 Ringing
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-01-cle-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-01-c
Call-ID: 01-clean-rr@198.51.100.10
CSeq: 1 INVITE
Record-Route: <sip:203.0.113.5;lr>
To: <sip:bob@example.net>;tag=b1
Contact: <sip:bob@192.0.2.20:5060>
Allow: INVITE, ACK, CANCEL, BYE, OPTIONS
Content-Length: 0
---
U 2026/11/29 10:00:04.200000 203.0.113.5:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-01-cle-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-01-c
Call-ID: 01-clean-rr@198.51.100.10
CSeq: 1 INVITE
Record-Route: <sip:203.0.113.5;lr>
To: <sip:bob@example.net>;tag=b1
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
U 2026/11/29 10:00:04.231500 198.51.100.10:5060 -> 203.0.113.5:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-01-cle
Max-Forwards: 70
Route: <sip:203.0.113.5;lr>
From: "Alice" <sip:alice@example.com>;tag=a-01-c
To: <sip:bob@example.net>;tag=b1
Call-ID: 01-clean-rr@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
