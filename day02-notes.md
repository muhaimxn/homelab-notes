# Day 2 - 1 Dec 2026

## Summary
Fixed the VM's internet, learned Linux basics, and set up SSH and GitHub.

## 1. Fixing VM internet
- *Problem:* The VM had no internet.
- *Fix:*
  - Changed the VirtualBox adapter type to *Intel PRO/1000*.
  - Set dhcp4: true in the *netplan* file so the VM gets an IP automatically from the router.
- *Why it matters:* without a network, apt can't install anything.

## 2. Updating the system
- sudo apt update: refreshes the list of available packages.
- sudo apt upgrade: installs newer versions of installed packages.

## 3. Basic file commands
- ls, cd, pwd: view and move around folders.
- mkdir, touch, cp, mv, rm: create, copy, move and delete.

## 4. Checking server resources
- df -h: disk space.
- free -h: RAM usage.
- htop: live view of processes and CPU/RAM usage (q to quit).
- *Use case:* same commands I use for monthly reports at my internship.

## 5. Users, groups & permissions
- adduser: create a new user.
- groupadd: create a new group.
- chown: change the owner of a file/folder.
- chmod: change permissions (read/write/execute).
- *Why it matters:* controls who can access what, a basic part of server security.

## 6. SSH from Windows to the VM
- Used VirtualBox *port forwarding* (host port 2222 to guest port 22).
- Command from PowerShell: ssh -p 2222 min@127.0.0.1
- *Benefit:* can copy-paste commands instead of typing in the VM window.

## 7. GitHub
- Created a GitHub account and the homelab-notes repo.
- Set up an *SSH key* so I can push without typing a password.
- First push: day02-notes.md.

## Key takeaways
- Network problems are common, so I need to know how to check the adapter and IP config.
- User and permission management is essential for sysadmin work.
- Git keeps the history of every change to my notes.
