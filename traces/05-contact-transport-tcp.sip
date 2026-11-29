# SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
# Captured at the caller, UDP only. The callee answers over UDP but its Contact says ;transport=tcp.
# RFC 3263 4.1: a transport parameter in the URI SHOULD be used, so the caller tries TCP for the ACK.
# Nothing listens (or the firewall drops it): no SIP ACK appears in this UDP capture.
U 2026/11/29 10:00:00.000000 198.51.100.10:5060 -> 192.0.2.20:5060
INVITE sip:bob@192.0.2.20 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-05-tra-1
From: "Alice" <sip:alice@example.com>;tag=a-05-t
Call-ID: 05-transport-tcp@198.51.100.10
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
U 2026/11/29 10:00:01.900000 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-05-tra-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-05-t
Call-ID: 05-transport-tcp@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b5
Contact: <sip:bob@192.0.2.20:5060;transport=tcp>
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
U 2026/11/29 10:00:02.403200 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-05-tra-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-05-t
Call-ID: 05-transport-tcp@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b5
Contact: <sip:bob@192.0.2.20:5060;transport=tcp>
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
U 2026/11/29 10:00:03.404100 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-05-tra-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-05-t
Call-ID: 05-transport-tcp@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b5
Contact: <sip:bob@192.0.2.20:5060;transport=tcp>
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
U 2026/11/29 10:00:05.402700 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-05-tra-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-05-t
Call-ID: 05-transport-tcp@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b5
Contact: <sip:bob@192.0.2.20:5060;transport=tcp>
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
U 2026/11/29 10:00:09.405500 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-05-tra-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-05-t
Call-ID: 05-transport-tcp@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b5
Contact: <sip:bob@192.0.2.20:5060;transport=tcp>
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
U 2026/11/29 10:00:13.403900 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-05-tra-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-05-t
Call-ID: 05-transport-tcp@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b5
Contact: <sip:bob@192.0.2.20:5060;transport=tcp>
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
U 2026/11/29 10:00:17.406300 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-05-tra-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-05-t
Call-ID: 05-transport-tcp@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b5
Contact: <sip:bob@192.0.2.20:5060;transport=tcp>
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
U 2026/11/29 10:00:21.404400 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-05-tra-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-05-t
Call-ID: 05-transport-tcp@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b5
Contact: <sip:bob@192.0.2.20:5060;transport=tcp>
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
U 2026/11/29 10:00:25.402100 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-05-tra-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-05-t
Call-ID: 05-transport-tcp@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b5
Contact: <sip:bob@192.0.2.20:5060;transport=tcp>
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
U 2026/11/29 10:00:29.405000 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-05-tra-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-05-t
Call-ID: 05-transport-tcp@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b5
Contact: <sip:bob@192.0.2.20:5060;transport=tcp>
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
U 2026/11/29 10:00:33.403600 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-05-tra-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-05-t
Call-ID: 05-transport-tcp@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b5
Contact: <sip:bob@192.0.2.20:5060;transport=tcp>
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
U 2026/11/29 10:00:33.905200 192.0.2.20:5060 -> 198.51.100.10:5060
BYE sip:alice@198.51.100.10:5060 SIP/2.0
Via: SIP/2.0/UDP 192.0.2.20:5060;branch=z9hG4bK-bye-05-tra
Max-Forwards: 70
From: <sip:bob@192.0.2.20>;tag=b5
To: "Alice" <sip:alice@example.com>;tag=a-05-t
Call-ID: 05-transport-tcp@198.51.100.10
CSeq: 1 BYE
Content-Length: 0
