# SYNTHETIC trace written for sip-ack-timeout-doctor. Not captured from any real network.
# Captured at the caller side of a B2BUA. The ACK goes to the right place with the right tags and CSeq,
# but its Call-ID belongs to the B2BUA's other leg, so the callee cannot match it to the dialog.
U 2026/11/29 10:00:00.000000 198.51.100.10:5060 -> 192.0.2.20:5060
INVITE sip:bob@192.0.2.20 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-08-cal-1
From: "Alice" <sip:alice@example.com>;tag=a-08-c
Call-ID: 08-callid@198.51.100.10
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
U 2026/11/29 10:00:02.400000 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-08-cal-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-08-c
Call-ID: 08-callid@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b8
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
U 2026/11/29 10:00:02.400400 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-leg-b-
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-08-c
To: <sip:bob@192.0.2.20>;tag=b8
Call-ID: leg-b-7f3a@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:02.903200 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-08-cal-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-08-c
Call-ID: 08-callid@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b8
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
U 2026/11/29 10:00:02.903600 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-leg-b-
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-08-c
To: <sip:bob@192.0.2.20>;tag=b8
Call-ID: leg-b-7f3a@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:03.904100 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-08-cal-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-08-c
Call-ID: 08-callid@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b8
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
U 2026/11/29 10:00:03.904500 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-leg-b-
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-08-c
To: <sip:bob@192.0.2.20>;tag=b8
Call-ID: leg-b-7f3a@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:05.902700 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-08-cal-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-08-c
Call-ID: 08-callid@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b8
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
U 2026/11/29 10:00:05.903100 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-leg-b-
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-08-c
To: <sip:bob@192.0.2.20>;tag=b8
Call-ID: leg-b-7f3a@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:09.905500 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-08-cal-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-08-c
Call-ID: 08-callid@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b8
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
U 2026/11/29 10:00:09.905900 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-leg-b-
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-08-c
To: <sip:bob@192.0.2.20>;tag=b8
Call-ID: leg-b-7f3a@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:13.903900 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-08-cal-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-08-c
Call-ID: 08-callid@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b8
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
U 2026/11/29 10:00:13.904300 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-leg-b-
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-08-c
To: <sip:bob@192.0.2.20>;tag=b8
Call-ID: leg-b-7f3a@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:17.906300 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-08-cal-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-08-c
Call-ID: 08-callid@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b8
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
U 2026/11/29 10:00:17.906700 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-leg-b-
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-08-c
To: <sip:bob@192.0.2.20>;tag=b8
Call-ID: leg-b-7f3a@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:21.904400 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-08-cal-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-08-c
Call-ID: 08-callid@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b8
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
U 2026/11/29 10:00:21.904800 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-leg-b-
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-08-c
To: <sip:bob@192.0.2.20>;tag=b8
Call-ID: leg-b-7f3a@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:25.902100 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-08-cal-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-08-c
Call-ID: 08-callid@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b8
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
U 2026/11/29 10:00:25.902500 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-leg-b-
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-08-c
To: <sip:bob@192.0.2.20>;tag=b8
Call-ID: leg-b-7f3a@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:29.905000 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-08-cal-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-08-c
Call-ID: 08-callid@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b8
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
U 2026/11/29 10:00:29.905400 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-leg-b-
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-08-c
To: <sip:bob@192.0.2.20>;tag=b8
Call-ID: leg-b-7f3a@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:33.903600 192.0.2.20:5060 -> 198.51.100.10:5060
SIP/2.0 200 OK
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-08-cal-1;received=198.51.100.10;rport=5060
From: "Alice" <sip:alice@example.com>;tag=a-08-c
Call-ID: 08-callid@198.51.100.10
CSeq: 1 INVITE
To: <sip:bob@192.0.2.20>;tag=b8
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
U 2026/11/29 10:00:33.904000 198.51.100.10:5060 -> 192.0.2.20:5060
ACK sip:bob@192.0.2.20:5060 SIP/2.0
Via: SIP/2.0/UDP 198.51.100.10:5060;branch=z9hG4bK-ack-leg-b-
Max-Forwards: 70
From: "Alice" <sip:alice@example.com>;tag=a-08-c
To: <sip:bob@192.0.2.20>;tag=b8
Call-ID: leg-b-7f3a@198.51.100.10
CSeq: 1 ACK
Content-Length: 0
---
U 2026/11/29 10:00:34.402600 192.0.2.20:5060 -> 198.51.100.10:5060
BYE sip:alice@198.51.100.10:5060 SIP/2.0
Via: SIP/2.0/UDP 192.0.2.20:5060;branch=z9hG4bK-bye-08-cal
Max-Forwards: 70
From: <sip:bob@192.0.2.20>;tag=b8
To: "Alice" <sip:alice@example.com>;tag=a-08-c
Call-ID: 08-callid@198.51.100.10
CSeq: 1 BYE
Content-Length: 0
