#!/usr/bin/env bash
# Print CPU load, memory and disk usage, and warn when the root disk is over 80%.

echo "==== SYSTEM REPORT ===="

echo
echo "CPU Load:"
uptime

echo
echo "Memory Usage:"
free -h

echo
echo "Disk Usage:"
df -h

USAGE=$(df -P / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$USAGE" -gt 80 ]; then
    echo "Warning: Disk usage exceeded 80%"
else
    echo "Disk usage normal"
fi
