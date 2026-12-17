# Day 13 - DHCP and DNS on Windows Server (17 Dec 2026)

## What I did
- Disabled VirtualBox DHCP on the NAT Network (labnat)
- Installed and authorized the DHCP Server role on DC1
- Created scope LAB-Scope (10.0.2.100 - 10.0.2.150), gateway 10.0.2.1, DNS 10.0.2.15
- Set CLIENT1 to obtain IP and DNS automatically
- Created a reverse lookup zone, plus A and PTR records for fileserver
- Stopped the DHCP service to simulate an outage, then restored it

## Problem and fix
Network properties would not open on CLIENT1. Likely cause: the signed-in user was affected by the Block-ControlPanel GPO. Fix: signed in as domain Administrator.

## What I learned
- A record: name to IP. PTR record: IP to name.
- A 169.254.x.x (APIPA) address means the client could not get an IP from a DHCP server.
