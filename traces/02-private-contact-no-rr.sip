# SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
# Captured at the caller. The callee sits behind a NAT (public 192.0.2.50) and puts its LAN address
# 192.168.1.20 in the 200 OK Contact. No proxy, no Record-Route, so the caller sends every ACK to
# 192.168.1.20 (RFC 3261 12.1.2 + 12.2.1.1). The callee never sees one, retransmits the 200 OK for
# 64*T1 = 32 s and then sends BYE.
U 2026/11/29 10:00:00.000000 198.51.100.10:5060 -> 192.0.2.50:5060
INVITE sip:bob@192.0.2.50 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-02-pri-1
From: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 INVITE
Max-Forwards: 70
To: <sip:bob@192.0.2.50>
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
U 2026/11/29 10:00:00.210000 192.0.2.50:5060 -> 198.51.100.10:5060
SIP/2.0 180 Ringing
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-02-pri-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.50>;tag=b2
Contact: <sip:bob@192.168.1.20:5060>
Allow: INVITE, ACK, CANCEL, BYE, OPTIONS
Content-Length: 0
---
U 2026/11/29 10:00:03.000000 192.0.2.50:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-02-pri-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.50>;tag=b2
Contact: <sip:bob@192.168.1.20:5060>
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
U 2026/11/29 10:00:03.000400 198.51.100.10:5060 -> 192.168.1.20:5060
ACK sip:bob@192.168.1.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-02-pri
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-02-p
To: <sip:bob@192.0.2.50>;tag=b2
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:03.503200 192.0.2.50:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-02-pri-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.50>;tag=b2
Contact: <sip:bob@192.168.1.20:5060>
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
U 2026/11/29 10:00:03.503600 198.51.100.10:5060 -> 192.168.1.20:5060
ACK sip:bob@192.168.1.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-02-pri
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-02-p
To: <sip:bob@192.0.2.50>;tag=b2
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:04.504100 192.0.2.50:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-02-pri-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.50>;tag=b2
Contact: <sip:bob@192.168.1.20:5060>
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
U 2026/11/29 10:00:04.504500 198.51.100.10:5060 -> 192.168.1.20:5060
ACK sip:bob@192.168.1.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-02-pri
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-02-p
To: <sip:bob@192.0.2.50>;tag=b2
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:06.502700 192.0.2.50:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-02-pri-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.50>;tag=b2
Contact: <sip:bob@192.168.1.20:5060>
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
U 2026/11/29 10:00:06.503100 198.51.100.10:5060 -> 192.168.1.20:5060
ACK sip:bob@192.168.1.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-02-pri
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-02-p
To: <sip:bob@192.0.2.50>;tag=b2
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:10.505500 192.0.2.50:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-02-pri-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.50>;tag=b2
Contact: <sip:bob@192.168.1.20:5060>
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
U 2026/11/29 10:00:10.505900 198.51.100.10:5060 -> 192.168.1.20:5060
ACK sip:bob@192.168.1.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-02-pri
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-02-p
To: <sip:bob@192.0.2.50>;tag=b2
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:14.503900 192.0.2.50:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-02-pri-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.50>;tag=b2
Contact: <sip:bob@192.168.1.20:5060>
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
U 2026/11/29 10:00:14.504300 198.51.100.10:5060 -> 192.168.1.20:5060
ACK sip:bob@192.168.1.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-02-pri
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-02-p
To: <sip:bob@192.0.2.50>;tag=b2
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:18.506300 192.0.2.50:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-02-pri-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.50>;tag=b2
Contact: <sip:bob@192.168.1.20:5060>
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
U 2026/11/29 10:00:18.506700 198.51.100.10:5060 -> 192.168.1.20:5060
ACK sip:bob@192.168.1.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-02-pri
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-02-p
To: <sip:bob@192.0.2.50>;tag=b2
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:22.504400 192.0.2.50:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-02-pri-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.50>;tag=b2
Contact: <sip:bob@192.168.1.20:5060>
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
U 2026/11/29 10:00:22.504800 198.51.100.10:5060 -> 192.168.1.20:5060
ACK sip:bob@192.168.1.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-02-pri
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-02-p
To: <sip:bob@192.0.2.50>;tag=b2
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:26.502100 192.0.2.50:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-02-pri-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.50>;tag=b2
Contact: <sip:bob@192.168.1.20:5060>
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
U 2026/11/29 10:00:26.502500 198.51.100.10:5060 -> 192.168.1.20:5060
ACK sip:bob@192.168.1.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-02-pri
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-02-p
To: <sip:bob@192.0.2.50>;tag=b2
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:30.505000 192.0.2.50:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-02-pri-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.50>;tag=b2
Contact: <sip:bob@192.168.1.20:5060>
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
U 2026/11/29 10:00:30.505400 198.51.100.10:5060 -> 192.168.1.20:5060
ACK sip:bob@192.168.1.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-02-pri
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-02-p
To: <sip:bob@192.0.2.50>;tag=b2
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:34.503600 192.0.2.50:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-02-pri-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.50>;tag=b2
Contact: <sip:bob@192.168.1.20:5060>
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
U 2026/11/29 10:00:34.504000 198.51.100.10:5060 -> 192.168.1.20:5060
ACK sip:bob@192.168.1.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-02-pri
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-02-p
To: <sip:bob@192.0.2.50>;tag=b2
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:35.006800 192.0.2.50:5060 -> 198.51.100.10:5060
BYE sip:alice@198.51.100.10:5060 SIP/2.0
Via: SIP/2.0/UDP 192.168.1.20:5060;branch=z9hG4bK-bye-02-pri
Max-Forwards: 70
From: <sip:bob@192.0.2.50>;tag=b2
To: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 BYE
Content-Length: 0
---
U 2026/11/29 10:00:35.007900 198.51.100.10:5060 -> 192.0.2.50:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 192.168.1.20:5060;branch=z9hG4bK-bye-02-pri
From: <sip:bob@192.0.2.50>;tag=b2
To: "Alice" <sip:alice@example.com>;tag=a-02-p
Call-ID: 02-private-contact@198.51.100.10
CSeq: 1 BYE
Content-Length: 0
