# Day 5 - Linux Networking and Firewall

- Checked IP, gateway and DNS with ip a, ip route, resolvectl status
- Tested connectivity with ping (IP vs domain name to separate network and DNS problems)
- Listed listening ports with ss -tulpn
- Configured ufw: allowed 22/tcp and 80/tcp before enabling, default deny incoming
- Added and deleted rules using ufw status numbered
- Reviewed SSH logins with last and journalctl -u ssh
