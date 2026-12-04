# Day 4 - Logs, Shell Script, Cron
- journalctl -u <service> to read service logs
- grep + tail on /var/log/auth.log to check SSH logins and failed passwords
- tail -f to follow logs live
- Wrote report.sh (uptime, df -h, free -h), made it executable with chmod +x
- Scheduled it with cron (crontab -e)
