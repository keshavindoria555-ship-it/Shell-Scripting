#!/bin/bash
echo "Enter log file name:"
read -r file

if [ -f "$file" ]; then
    tr '[:upper:]' '[:lower:]' < "$file" |
        tr -cs '[:alnum:]' '\n' |
        sort | uniq -c | sort -nr | head -10
else
    echo "Log file does not exist!"
fi
