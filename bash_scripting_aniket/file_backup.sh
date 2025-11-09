#!/bin/bash
# file_backup.sh - MaintainEase Backup Script
# Purpose: Makes a compressed copy of your Documents folder for safety.

SOURCE="$HOME/Documents"
TARGET="$HOME/Backups"
LOG="$HOME/maintain.log"
STAMP=$(date '+%Y-%m-%d_%H-%M-%S')
ARCHIVE="$TARGET/backup_$STAMP.tar.gz"

mkdir -p "$TARGET"

echo "Starting backup process..."
if tar -czf "$ARCHIVE" "$SOURCE" >>"$LOG" 2>&1; then
    echo "Backup complete: $ARCHIVE"
    echo "[$STAMP] Backup done successfully" >> "$LOG"
else
    echo "Backup failed. See $LOG for details."
    echo "[$STAMP] Backup failed" >> "$LOG"
fi
