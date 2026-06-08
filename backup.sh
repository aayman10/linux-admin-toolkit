#!/usr/bin/env bash 

BACKUP_DIR="$HOME/backups"
DATE=$(date +%F)

mkdir -p $BACKUP_DIR
tar -czf $BACKUP_DIR/etc_backup_$DATE.tar.gz /etc 
echo "Backup completed succefully"
