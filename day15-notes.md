# Day 15 - TCP Handshake, HTTP and Troubleshooting

## What I did
- Forwarded host port 8080 to VM port 80
- Captured HTTP traffic to nginx with tcpdump
- Analysed the .pcap file in Wireshark
- TCP handshake: SYN, SYN-ACK, ACK
- HTTP is plain text (GET request, 200 OK response)

## Troubleshooting practice
- Test A: stopped nginx (service down)
- Test B: blocked port 80 with ufw (firewall block)

## Key lesson
- Reset [R.]: host is reachable, check the service
- Repeated SYN, no reply: check the firewall or network
