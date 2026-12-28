# Day 18: Zabbix Service Monitoring and Incident Simulation

## Goal
Practise the NOC workflow: monitor, alert, acknowledge, recover.

## Test service
    mkdir -p ~/webtest && cd ~/webtest
    python3 -m http.server 8888 --bind 127.0.0.1

## Zabbix configuration
- Host: Zabbix server
- Item: Web test port 8888 (Simple check, every 30s)
- Key: net.tcp.service[tcp,127.0.0.1,8888]
- Values: 1 = up, 0 = down
- Trigger (High): Web test service is DOWN
- Expression: last(/Zabbix server/net.tcp.service[tcp,127.0.0.1,8888])=0
- Dashboard: Homelab NOC (Problems and Item value widgets)

## Incident simulation
1. Stopped the service with Ctrl+C.
2. Problem appeared in Zabbix.
3. Acknowledged it with an investigation message.
4. Checked the port: ss -tulpn | grep 8888
5. Restarted the service.
6. Problem changed to RESOLVED.

## What I learned
- An item collects data; a trigger decides when it is a problem.
- Acknowledging tells the team someone is handling it.
