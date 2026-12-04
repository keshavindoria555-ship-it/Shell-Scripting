#!/bin/bash
echo "Enter CSV file name:"
read -r file

if [ -f "$file" ]; then
    awk -F',' '{print $1 "," $3}' "$file"
else
    echo "File does not exist!"
fi
