# Day 6 - Linux Backup (8 Dec 2026)

## Why backup matters
Data loss can happen from deletion, disk failure or human error.
A backup is only useful if the restore has been tested.

## tar (archive + compress)
- Create: tar -czvf data-$(date +%F).tar.gz -C ~/lab data
- List contents: tar -tzvf file.tar.gz
- Restore: tar -xzvf file.tar.gz -C ~/lab
- Flags: c = create, x = extract, t = list, z = gzip, v = verbose, f = file

## rsync (incremental backup)
- rsync -av source/ destination/ copies only changed files
- Trailing slash on source means "copy the contents"
- --delete makes destination identical to source
- Always run --dry-run first to preview what will change

## Backup script (backup.sh)
- Creates a timestamped tar.gz backup
- Deletes backups older than 7 days (retention) with find -mtime +7 -delete
- Writes a line to backup.log after each run
- Made executable with chmod +x

## cron automation
- crontab -e to edit, crontab -l to list
- Format: m h dom mon dow command
- 0 2 * * * /home/min/backup.sh runs daily at 2:00 AM
- Fields must be separated by spaces

## Lessons learned
- A typo in the script name or missing spaces in cron means the job silently fails
- Test cron with a short interval first, then change it back
- Check disk usage with du -sh and df -h so backups do not fill the disk
