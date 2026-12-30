# Day 20 - SNMP Monitoring with Zabbix (30 Dec 2026)

## Goal
Monitor the Ubuntu Server using SNMPv2c.

## Steps
1. Installed the SNMP agent and tools
   ```
   sudo apt update
   sudo apt install snmpd snmp -y
   ```
2. Backed up `/etc/snmp/snmpd.conf`
3. Commented out the default `public` community and added a
   read-only community, limited to localhost
   ```
   rocommunity <community-string> 127.0.0.1
   ```
4. Restarted and checked the service
   ```
   sudo systemctl restart snmpd
   systemctl status snmpd
   ```
5. Tested with snmpwalk
   ```
   snmpwalk -v2c -c <community-string> 127.0.0.1 1.3.6.1.2.1.1
   ```
6. Added the host in Zabbix (template: Linux by SNMP, port 161,
   macro `{$SNMP_COMMUNITY}`)

## What I learned
- SNMP lets a monitoring server query device information
- Each piece of data is identified by an OID
- SNMPv2c sends the community string in plain text; SNMPv3 adds
  authentication and encryption
