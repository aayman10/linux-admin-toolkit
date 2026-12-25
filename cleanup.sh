#!/usr/bin/env bash
# Delete *.log files older than a number of days.
# Usage: cleanup.sh <log_dir> [days]
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Usage: $0 <log_dir> [days]" >&2
    exit 1
fi

LOG_DIR="$1"
DAYS="${2:-7}"

if [ ! -d "$LOG_DIR" ]; then
    echo "Directory not found: $LOG_DIR" >&2
    exit 1
fi

DELETED=$(find "$LOG_DIR" -type f -name '*.log' -mtime +"$DAYS" -print -delete)

if [ -n "$DELETED" ]; then
    echo "Old logs removed:"
    echo "$DELETED"
else
    echo "No old logs found"
fi
