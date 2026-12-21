# Day 14 - Packet Analysis with Wireshark (ICMP, DNS, DHCP)

Date: 21 Dec 2026

## Goal
Learn to read real network traffic with Wireshark, so I can troubleshoot
by looking at actual packets instead of guessing.

## 1. ICMP (ping)
- Filter: `icmp`
- Command: `ping 8.8.8.8 -n 4`
- Result: 4 Echo requests and 4 Echo replies
- Learned: ping is a request/reply pair. If a request has no reply,
  the host is down, or something (firewall, route) is blocking it.

## 2. DNS
- Filter: `dns`
- Commands: `ipconfig /flushdns`, `nslookup google.com`
- Result: a Standard query (type A) and a Standard query response with the IP
- Learned: the client asks its DNS server (my home router) to resolve a name.
  An A record maps a name to an IPv4 address.

## 3. DHCP (DORA)
- Filter: `dhcp`
- Commands: `ipconfig /release`, `ipconfig /renew`
- Result: Discover, Offer, Request, ACK
  - Discover: client broadcasts "is there a DHCP server?"
  - Offer: server offers an IP
  - Request: client accepts the offer
  - ACK: server confirms the lease
- In the Offer packet I checked: offered IP, lease time,
  router (option 3) and DNS server (option 6)

## Useful display filters
| Filter | Shows |
|---|---|
| `icmp` | ping traffic |
| `dns` | DNS queries and responses |
| `dhcp` | DHCP packets |
| `ip.addr == x.x.x.x` | traffic to or from one host |

## Troubleshooting takeaways
- No Offer after Discover: DHCP server unreachable or down
- Query with no response: DNS server problem
- Request with no reply: host down or blocked

## Next
TCP 3-way handshake and HTTP to nginx, captured with tcpdump in the Ubuntu VM.
