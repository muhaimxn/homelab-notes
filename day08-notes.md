# Day 8 - LVM (Logical Volume Manager)

## Concepts
- PV (Physical Volume): a disk prepared for LVM
- VG (Volume Group): a pool made from one or more PVs
- LV (Logical Volume): a flexible "partition" carved from the VG

## Commands used
- pvcreate / pvs: create and list PVs
- vgcreate / vgs: create and list VGs
- lvcreate / lvs: create and list LVs
- mkfs.ext4, mount: format and mount the LV
- lvextend -L +2G -r: grow the LV and filesystem online

## Key takeaways
- LVM lets storage grow without downtime or reformatting
- The -r flag resizes the filesystem together with the LV
- Persistent mount via /etc/fstab using /dev/mapper/vg_lab-lv_data
- Always test with `mount -a` before rebooting
