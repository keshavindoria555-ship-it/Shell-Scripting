#!/bin/bash
echo "Enter directory to back up:"
read -r dir

if [ ! -d "$dir" ]; then
    echo "Directory does not exist!"
    exit 1
fi

timestamp=$(date +%Y%m%d_%H%M%S)
folder_name=$(basename "$dir")
archive="${folder_name}_backup_${timestamp}.tar.gz"

tar -czf "$archive" -C "$(dirname "$dir")" "$folder_name"
echo "Backup created: $archive"
