# Day 19 - Grafana with Zabbix

## What I did
- Installed Grafana from the official apt repository
- Installed and enabled the Zabbix plugin
- Added port forwarding (3000) and a ufw rule
- Connected Grafana to the Zabbix API
- Built a "Homelab NOC" dashboard for my laptop

## Troubleshooting
- Data source failed because I used port 80.
  Zabbix was listening on port 8080 inside the VM.
  Fixed URL: http://localhost:8080/api_jsonrpc.php
