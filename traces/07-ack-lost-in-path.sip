# SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
# Captured at the caller. Public Contact, correct CSeq, tags and Call-ID; an ACK leaves the caller for
# 192.0.2.20:5060 after every 200 OK, yet the 200 OK keeps coming and the callee hangs up at 32 s.
# The messages are fine; something on the path (a NAT, SIP ALG or firewall) eats the ACK.
U 2026/11/29 10:00:00.000000 198.51.100.10:5060 -> 192.0.2.20:5060
INVITE sip:bob@192.0.2.20 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-07-ack-1
From: "Alice" <sip:alice@example.com>;tag=a-07-a
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 INVITE
Max-Forwards: 70
To: <sip:bob@192.0.2.20>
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
U 2026/11/29 10:00:02.200000 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-07-ack-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-07-a
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b7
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
U 2026/11/29 10:00:02.200400 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-07-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-07-a
To: <sip:bob@192.0.2.20>;tag=b7
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:02.703200 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-07-ack-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-07-a
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b7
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
U 2026/11/29 10:00:02.703600 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-07-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-07-a
To: <sip:bob@192.0.2.20>;tag=b7
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:03.704100 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-07-ack-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-07-a
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b7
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
U 2026/11/29 10:00:03.704500 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-07-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-07-a
To: <sip:bob@192.0.2.20>;tag=b7
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:05.702700 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-07-ack-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-07-a
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b7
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
U 2026/11/29 10:00:05.703100 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-07-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-07-a
To: <sip:bob@192.0.2.20>;tag=b7
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:09.705500 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-07-ack-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-07-a
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b7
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
U 2026/11/29 10:00:09.705900 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-07-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-07-a
To: <sip:bob@192.0.2.20>;tag=b7
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:13.703900 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-07-ack-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-07-a
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b7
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
U 2026/11/29 10:00:13.704300 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-07-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-07-a
To: <sip:bob@192.0.2.20>;tag=b7
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:17.706300 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-07-ack-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-07-a
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b7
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
U 2026/11/29 10:00:17.706700 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-07-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-07-a
To: <sip:bob@192.0.2.20>;tag=b7
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:21.704400 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-07-ack-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-07-a
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b7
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
U 2026/11/29 10:00:21.704800 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-07-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-07-a
To: <sip:bob@192.0.2.20>;tag=b7
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:25.702100 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-07-ack-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-07-a
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b7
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
U 2026/11/29 10:00:25.702500 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-07-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-07-a
To: <sip:bob@192.0.2.20>;tag=b7
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:29.705000 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-07-ack-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-07-a
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b7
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
U 2026/11/29 10:00:29.705400 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-07-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-07-a
To: <sip:bob@192.0.2.20>;tag=b7
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:33.703600 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-07-ack-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-07-a
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b7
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
U 2026/11/29 10:00:33.704000 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-07-ack
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-07-a
To: <sip:bob@192.0.2.20>;tag=b7
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:34.203300 192.0.2.20:5060 -> 198.51.100.10:5060
BYE sip:alice@198.51.100.10:5060 SIP/2.0
Via: SIP/2.0/UDP 192.0.2.20:5060;branch=z9hG4bK-bye-07-ack
Max-Forwards: 70
From: <sip:bob@192.0.2.20>;tag=b7
To: "Alice" <sip:alice@example.com>;tag=a-07-a
Call-ID: 07-ack-lost@198.51.100.10
CSeq: 1 BYE
Content-Length: 0
