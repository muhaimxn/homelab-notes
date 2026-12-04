#!/bin/bash
echo "=== System Report ==="
date
echo "--- Uptime ---"
uptime
echo "--- Disk ---"
df -h /
echo "--- Memory ---"
free -h
