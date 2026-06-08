#!/usr/bin/env bash

SERVICE=sshd

if systemctl is-active --quiet "$SERVICE"; then
    echo "$SERVICE is running"
else
    echo "$SERVICE stopped"

    if sudo systemctl restart "$SERVICE"; then
        echo "$SERVICE restarted successfully"
    else
        echo "Failed to restart $SERVICE"
    fi
fi
