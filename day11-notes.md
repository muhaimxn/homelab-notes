# Day 11 - Domain Join, GPO and File Share

Date: 15 Dec 2026

## Goal
Join a Windows client to the homelab.local domain, then manage it with Group Policy and a shared folder.

## Lab Network
- DC1 (Windows Server 2022) and CLIENT1 (Windows 10 client) both attached to a VirtualBox NAT Network named labnat (10.0.2.0/24, DHCP disabled).
- DC1: 10.0.2.15 (static). CLIENT1: 10.0.2.20 (static), DNS pointing to DC1.
- Reason: VMs on plain NAT mode cannot see each other. A NAT Network puts them in one shared subnet.

## What I did
1. Created the CLIENT1 VM and set its IP and DNS manually.
2. Verified DNS with `nslookup homelab.local`.
3. Joined CLIENT1 to homelab.local and logged in as HOMELAB\ali (checked with `whoami`).
4. Created OU Hospital > Workstations and moved CLIENT1 into it.
5. Created GPO Block-ControlPanel (User Configuration > Administrative Templates > Control Panel > Prohibit access to Control Panel and PC settings) and linked it to OU Users.
6. Verified with `gpupdate /force`, log off/on, and `gpresult /r`.
7. Created a file share IT-Docs on DC1 with share permission Change and NTFS permission Modify for group IT-Helpdesk only.
8. Tested: ali (member of IT-Helpdesk) can write; siti (not a member) gets Access is denied.
9. Created GPO Map-ITDocs (User Configuration > Preferences > Drive Maps) to map Z: to \\DC1\IT-Docs automatically.

## Key concepts
- DNS is critical for AD. Clients find the domain controller through DNS records, so the client's DNS must point to the DC.
- A GPO only applies if it is linked to the OU that contains the target object. User settings apply to user objects, so the GPO had to be linked to OU Users, not Workstations.
- Effective access to a share = the stricter of share permissions and NTFS permissions.
- Group membership changes only take effect after the user logs off and on again.

## Problems and fixes
- Could not create an OU named Computers: the name conflicts with the built-in Computers container. Used the name Workstations instead.
- GPO did not apply: it was linked to the OU that held the computer, but it was a user policy. Linked it to OU Users instead.

## Snapshots
- DC1 and CLIENT1: domain-joined, gpo-fileshare
