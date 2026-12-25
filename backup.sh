#!/usr/bin/env bash
# Back up a directory to a dated .tar.gz archive.
# Usage: backup.sh [source_dir] [backup_dir]
# Run as root to back up /etc: some of its files are readable by root only.
set -euo pipefail

SOURCE_DIR="${1:-/etc}"
BACKUP_DIR="${2:-$HOME/backups}"
ARCHIVE="$BACKUP_DIR/$(basename "$SOURCE_DIR")_backup_$(date +%F).tar.gz"

umask 077 # only the owner can read the archive: /etc contains password hashes
mkdir -p "$BACKUP_DIR"

# Write to a temporary name first, so a failed run never leaves a broken
# archive that looks like a good backup.
if tar -czf "$ARCHIVE.partial" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
    mv "$ARCHIVE.partial" "$ARCHIVE"
    echo "Backup completed successfully: $ARCHIVE"
else
    rm -f "$ARCHIVE.partial"
    echo "Backup of $SOURCE_DIR failed" >&2
    exit 1
fi
