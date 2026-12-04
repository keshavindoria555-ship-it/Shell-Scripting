#!/bin/bash

echo "Enter directory to clean:"
read -r dir

if [ ! -d "$dir" ] || [ "$dir" = "/" ] || [ "$dir" = "$HOME" ]; then
    echo "Invalid or unsafe directory. Nothing deleted."
    exit 1
fi

echo "These .tmp files are older than 7 days:"
find "$dir" -maxdepth 1 -type f -name "*.tmp" -mtime +7 -print

echo "Type YES to confirm deletion:"
read -r confirm

if [ "$confirm" = "YES" ]; then
    find "$dir" -maxdepth 1 -type f -name "*.tmp" -mtime +7 -delete
    echo "Cleanup completed."
else
    echo "Deletion cancelled."
fi
