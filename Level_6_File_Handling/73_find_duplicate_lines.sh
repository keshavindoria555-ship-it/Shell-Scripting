#!/bin/bash
echo "Enter file name:"
read -r file

if [ -f "$file" ]; then
    sort "$file" | uniq -d
else
    echo "File does not exist!"
fi
