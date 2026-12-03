#!/bin/bash
while true; do
    echo
    echo "===== MAIN MENU ====="
    echo "1. Say hello"
    echo "2. Show current date"
    echo "3. Show current directory"
    echo "4. List files"
    echo "5. Exit"
    read -rp "Choose an option: " choice
    case "$choice" in
        1) echo "Hello! Welcome to Bash scripting." ;;
        2) date ;;
        3) pwd ;;
        4) ls -la ;;
        5) echo "Goodbye!"; break ;;
        *) echo "Invalid choice. Try again." ;;
    esac
done
