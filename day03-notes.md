# Day 3 - 2 Dec 2026

## Summary
Learned how to inspect and stop processes, manage services with systemd, and read logs.

## 1. Processes
- A *process* is a running program. When a server is slow, the first thing to check is what is using the CPU/RAM.
- ps aux: lists all running processes (the %CPU and %MEM columns show resource usage).
- sleep 300 &: starts a dummy process in the background.
- ps aux | grep sleep: finds a process by name. The grep command itself also shows up in the result, which is normal.
- kill <PID>: stops a process using its *PID* (process ID). I killed the sleep 300 process, not the grep line.
- pgrep sleep: returns only the PID of matching processes, without the grep line.

## 2. Services (systemd)
- A *service* is a program that runs continuously in the background (e.g. SSH, a web server). systemctl is the tool to manage them.
- Installed nginx as practice: sudo apt install nginx -y
- systemctl status nginx: shows the state (active (running) or inactive (dead)).
- sudo systemctl stop nginx: stops the service.
- sudo systemctl start nginx: starts the service.
- sudo systemctl restart nginx: restarts it (used after changing config).
- systemctl is-enabled nginx: enabled means it starts automatically at boot.
- systemctl list-units --type=service --state=running: lists all running services.
- *Mistake I made:* I typed --type=services (plural) and joined options without a space. The correct unit type is service (singular) and options must be separated by spaces.

## 3. Logs
- Logs are the first place to look when something breaks.
- journalctl -u nginx -n 20: last 20 log lines for the nginx service.
- sudo journalctl -u ssh -n 20: SSH logs (shows my own logins).
- journalctl -p err -n 20: errors only.
- sudo tail -n 10 /var/log/auth.log: login and sudo activity.
- Stopped and started nginx, then checked journalctl -u nginx -n 10 to see those events in the log.

## Key takeaways
- ps and kill let me find and stop a problem process by its PID.
- systemctl is the standard way to control services on Ubuntu.
- Logs explain why a service failed, so check them before guessing.
- nginx is installed and will be reused later for the mock hospital website.
