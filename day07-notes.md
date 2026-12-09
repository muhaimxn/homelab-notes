# Day 7 - Disk Management
- Added a second virtual disk in VirtualBox
- lsblk, fdisk: created partition /dev/sdb1
- mkfs.ext4: created filesystem
- mount to /mnt/data, made persistent with /etc/fstab (UUID from blkid)
- Tested with mount -a before reboot to avoid boot failure
- df -h and du -sh to find what uses disk space
