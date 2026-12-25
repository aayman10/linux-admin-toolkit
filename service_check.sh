#!/usr/bin/env bash
# Check a systemd service and restart it if it is not running.
# Usage: service_check.sh [service]     e.g. ssh on Ubuntu, sshd on RHEL
# Restarting needs root, so run it as root (or from root's crontab).

SERVICE="${1:-sshd}"

if systemctl is-active --quiet "$SERVICE"; then
    echo "$SERVICE is running"
else
    echo "$SERVICE stopped"

    if systemctl restart "$SERVICE"; then
        echo "$SERVICE restarted successfully"
    else
        echo "Failed to restart $SERVICE" >&2
        exit 1
    fi
fi
