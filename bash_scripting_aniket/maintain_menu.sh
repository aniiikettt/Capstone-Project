#!/bin/bash
# maintain_menu.sh - MaintainEase Control Panel

while true; do
    clear
    echo "============================="
    echo "   MaintainEase Main Menu    "
    echo "============================="
    echo "1. Run Backup"
    echo "2. Clean System"
    echo "3. Check Logs"
    echo "4. Exit"
    echo "-----------------------------"
    read -p "Choose an option [1-4]: " opt

    case $opt in
        1) bash file_backup.sh ;;
        2) bash system_clean.sh ;;
        3) bash log_check.sh ;;
        4) echo "Goodbye from MaintainEase."; exit 0 ;;
        *) echo "Invalid input. Try again.";;
    esac
    read -p "Press Enter to continue..."
done
