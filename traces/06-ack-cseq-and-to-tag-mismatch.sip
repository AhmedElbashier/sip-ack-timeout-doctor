# SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
# Captured at the caller. The first INVITE (CSeq 1) is challenged with 401, the retry is CSeq 2 and is
# answered 200 OK. The caller's ACK goes to the right address but reuses CSeq 1 and drops the To tag,
# so it matches no dialog (RFC 3261 13.2.2.4: same CSeq number as the INVITE; 12.2.1.1: remote tag in To).
U 2026/11/29 10:00:00.000000 198.51.100.10:5060 -> 192.0.2.20:5060
INVITE sip:bob@example.net SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-06-ack-1
From: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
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
U 2026/11/29 10:00:00.095000 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 401 Unauthorized
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-06-ack-1
From: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@example.net>;tag=u401
WWW-Authenticate: Digest realm="example.net", nonce="c2ludGhldGlj", algorithm=MD5
Content-Length: 0
---
U 2026/11/29 10:00:00.096000 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@example.net SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-06-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-06-a
To: <sip:bob@example.net>;tag=u401
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:00.120000 198.51.100.10:5060 -> 192.0.2.20:5060
INVITE sip:bob@example.net SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-06-ack-2
From: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 2 INVITE
Max-Forwards: 70
To: <sip:bob@example.net>
Contact: <sip:alice@198.51.100.10:5060>
Authorization: Digest username="alice", realm="example.net", nonce="c2ludGhldGlj", uri="sip:bob@example.net", response="00000000000000000000000000000000", algorithm=MD5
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
U 2026/11/29 10:00:02.600000 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-06-ack-2;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 2 INVITE
To: <sip:bob@example.net>;tag=b6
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
U 2026/11/29 10:00:02.600400 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-06-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-06-a
To: <sip:bob@example.net>
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:03.103200 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-06-ack-2;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 2 INVITE
To: <sip:bob@example.net>;tag=b6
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
U 2026/11/29 10:00:03.103600 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-06-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-06-a
To: <sip:bob@example.net>
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:04.104100 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-06-ack-2;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 2 INVITE
To: <sip:bob@example.net>;tag=b6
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
U 2026/11/29 10:00:04.104500 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-06-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-06-a
To: <sip:bob@example.net>
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:06.102700 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-06-ack-2;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 2 INVITE
To: <sip:bob@example.net>;tag=b6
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
U 2026/11/29 10:00:06.103100 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-06-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-06-a
To: <sip:bob@example.net>
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:10.105500 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-06-ack-2;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 2 INVITE
To: <sip:bob@example.net>;tag=b6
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
U 2026/11/29 10:00:10.105900 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-06-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-06-a
To: <sip:bob@example.net>
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:14.103900 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-06-ack-2;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 2 INVITE
To: <sip:bob@example.net>;tag=b6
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
U 2026/11/29 10:00:14.104300 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-06-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-06-a
To: <sip:bob@example.net>
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:18.106300 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-06-ack-2;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 2 INVITE
To: <sip:bob@example.net>;tag=b6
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
U 2026/11/29 10:00:18.106700 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-06-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-06-a
To: <sip:bob@example.net>
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:22.104400 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-06-ack-2;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 2 INVITE
To: <sip:bob@example.net>;tag=b6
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
U 2026/11/29 10:00:22.104800 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-06-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-06-a
To: <sip:bob@example.net>
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:26.102100 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-06-ack-2;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 2 INVITE
To: <sip:bob@example.net>;tag=b6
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
U 2026/11/29 10:00:26.102500 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-06-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-06-a
To: <sip:bob@example.net>
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:30.105000 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-06-ack-2;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 2 INVITE
To: <sip:bob@example.net>;tag=b6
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
U 2026/11/29 10:00:30.105400 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-06-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-06-a
To: <sip:bob@example.net>
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:34.103600 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-06-ack-2;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 2 INVITE
To: <sip:bob@example.net>;tag=b6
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
U 2026/11/29 10:00:34.104000 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-06-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-06-a
To: <sip:bob@example.net>
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:34.604000 192.0.2.20:5060 -> 198.51.100.10:5060
BYE sip:alice@198.51.100.10:5060 SIP/2.0
Via: SIP/2.0/UDP 192.0.2.20:5060;branch=z9hG4bK-bye-06-ack
Max-Forwards: 70
From: <sip:bob@example.net>;tag=b6
To: "Alice" <sip:alice@example.com>;tag=a-06-a
Call-ID: 06-ack-mismatch@198.51.100.10
CSeq: 1 BYE
Content-Length: 0
