#!/bin/bash
if [ $# -ne 1 ] || [ "$1" != "run" ]; then
    echo "Usage: $0 run" >&2
    exit 2
fi
echo "Hostname: $(hostname)"
echo "Date: $(date +%F)"
disk=$(df / | tail -n 1 | awk '{print $5}' | tr -d '%')
echo "Disk used on /: ${disk}%"
echo "Memory used: $(free -m | awk '/^Mem:/ {print $3}') MB of $(free -m | awk '/^Mem:/ {print $2}') MB"
echo "Processes: $(ps -e --no-headers | wc -l)"
echo "Top 3 CPU processes:"
ps -eo pid,pcpu,comm --no-headers --sort=-pcpu | head -n 3
if systemctl is-active --quiet cron; then
    echo "Service cron: active"
else
    echo "Service cron: not active"
fi
if [ "$disk" -ge 90 ]; then
    echo "WARNING: disk is ${disk}% full" >&2
    exit 1
fi
exit 0
