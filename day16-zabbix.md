# Day 16 - Zabbix 8.0 LTS Setup

## Done
- Installed Zabbix server, web frontend and agent 2 on Ubuntu Server
- Used PostgreSQL as the database
- Served the web UI with Nginx on port 8080
- VirtualBox port forwarding: host 8081 -> guest 8080
- Checked CPU, memory and disk in Latest data

## Issue and fix
- Port forwarding error: host port 8080 was already used
  by the HTTP rule. Changed the Zabbix host port to 8081.

## Next
- Test triggers and alerts
