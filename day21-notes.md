# Day 21 - Centralized Logging with rsyslog

## What I did
- Configured Ubuntu Server as a syslog server (UDP/TCP 514)
- Stored remote logs per hostname in /var/log/remote
- Opened ufw and VirtualBox port forwarding
- Sent simulated switch link down/up messages from PowerShell (UDP)
- Read logs with tail -f and grep
- Set up logrotate (daily, keep 7)

## Why it matters
Central logs help a NOC find the time and cause of an incident in one place.


