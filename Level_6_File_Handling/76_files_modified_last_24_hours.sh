#!/bin/bash
echo "Enter directory path:"
read -r dir

if [ -d "$dir" ]; then
    find "$dir" -type f -mmin -1440
else
    echo "Directory does not exist!"
fi
