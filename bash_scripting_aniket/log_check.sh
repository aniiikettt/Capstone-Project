#!/bin/bash
# log_check.sh - MaintainEase Log Checker
# Scans the log file for issues or failures.

LOG="$HOME/maintain.log"
REPORT="$HOME/maintain_issues.txt"

if [[ ! -f "$LOG" ]]; then
    echo "No log file found."
    exit 1
fi

echo "Checking logs for issues..."
grep -iE "error|fail|denied" "$LOG" > "$REPORT"

if [[ -s "$REPORT" ]]; then
    echo "Issues found. Saved to $REPORT"
else
    echo "No problems found in the logs."
fi
