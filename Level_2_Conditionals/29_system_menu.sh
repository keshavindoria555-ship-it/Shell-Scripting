#!/bin/bash

while true
do
    echo ""
    echo "===== SYSTEM MENU ====="
    echo "1. Show Current Date"
    echo "2. Show Current Time"
    echo "3. Show Current User"
    echo "4. Show Current Directory"
    echo "5. List Files"
    echo "6. Exit"

    echo "Enter your choice:"
    read choice

    case $choice in
        1)
            echo "Current Date: $(date +%Y-%m-%d)"
            ;;
        2)
            echo "Current Time: $(date +%H:%M:%S)"
            ;;
        3)
            echo "Current User: $(whoami)"
            ;;
        4)
            echo "Current Directory: $(pwd)"
            ;;
        5)
            echo "Files and Directories:"
            ls
            ;;
        6)
            echo "Exiting System Menu. Goodbye!"
            exit 0
            ;;
        *)
            echo "Invalid choice! Please select between 1 and 6."
            ;;
    esac
done
