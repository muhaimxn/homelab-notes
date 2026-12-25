# Day 17 - Monitoring a Windows host with Zabbix

## What I did
- Installed Zabbix Agent 2 on my Windows laptop (host: LAPTOP-MIN)
- Forwarded port 10051 in VirtualBox to the Zabbix server VM
- Added the host with the "Windows by Zabbix agent active" template
- Checked CPU, memory and disk in Latest data
- Created a nodata trigger (3 minutes)
- Stopped the agent service to simulate a problem, then started it again

## What I learned
- Active checks: the agent sends data to the server (port 10051)
- Passive checks: the server asks the agent for data (port 10050)
- A trigger turns missing or bad data into an alert
