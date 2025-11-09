#!/bin/bash
# system_clean.sh - MaintainEase Cleanup Script
# Removes temporary files and logs disk space usage.

LOG="$HOME/maintain.log"
TEMP="/tmp"

echo "Cleaning up temporary files..."
if rm -rf ${TEMP:?}/*; then
    echo "Temporary files removed."
else
    echo "Error: Could not clean temporary files."
fi

echo "Disk usage report:" >> "$LOG"
df -h >> "$LOG"
echo "Cleanup completed at $(date)" >> "$LOG"
