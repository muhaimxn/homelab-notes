# Day 10 - Windows Server and Active Directory (14 Dec 2026)

## Goal
Build a Windows Server 2022 domain controller in VirtualBox and fix an SSH login problem on the Ubuntu VM.

## What I did today
1. Downloaded the Windows Server 2022 evaluation ISO (180-day trial).
2. Created VM `WS2022-DC1` (4GB RAM, 2 CPU, 50GB disk, NAT, Intel PRO/1000 MT adapter).
3. Installed Windows Server 2022 Standard (Desktop Experience).
4. Renamed the server to `DC1`.
5. Set a static IP: 10.0.2.15/24, gateway 10.0.2.2, DNS 10.0.2.3.
6. Took a snapshot: `fresh-install-DC1`.
7. Installed the AD DS role and promoted DC1 to a domain controller (new forest `homelab.local`).
8. Pointed DNS to itself (10.0.2.15) and added a forwarder (8.8.8.8) so internet still works.
9. Created OUs (Hospital > Users, Groups), users (ali, siti) and the group IT-Helpdesk.
10. Added ali to IT-Helpdesk.
11. Took a snapshot: `ad-installed`.

## Key concepts
- **Active Directory (AD)**: central directory of users, groups and computers.
- **Domain Controller (DC)**: server that holds AD and handles logins.
- **DNS**: AD depends on DNS to find the DC, so the DC uses itself as its DNS server and forwards other queries to the internet.
- **OU (Organizational Unit)**: folder-like container to organise AD objects and apply policy later.
- **Static IP**: a DC must not change IP, or clients will not find it.
- **Snapshot**: saved VM state to roll back to if a change breaks something.

## Problems and fixes
### SSH from Windows to the Ubuntu VM: `Permission denied (publickey)`
- **Cause**: my private key was named `homelab_vm`, not a default name (`id_ed25519`, `id_rsa`), so the SSH client never tried it. Password login was already disabled by SSH hardening, so no fallback existed.
- **Diagnosis**: `ssh -v` showed it only tried default key names; `dir $env:USERPROFILE\.ssh` showed the real key name.
- **Fix**: tested with `ssh -i $env:USERPROFILE\.ssh\homelab_vm -p 2222 min@127.0.0.1`, then added a `Host` entry with `IdentityFile` in `~/.ssh/config` so `ssh homelab` works.
- **Lesson**: run `ssh -v` first. It shows which keys are tried and where authentication fails. Do not re-enable password login as a shortcut.

## Next
- Join a client VM (Windows 10/11) to the domain.
- Group Policy (GPO), file shares and permissions.
