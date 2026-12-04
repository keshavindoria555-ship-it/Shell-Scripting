#!/bin/bash
echo "Enter file name:"
read -r file

if [ -f "$file" ]; then
    tr '[:upper:]' '[:lower:]' < "$file" |
        tr -cs '[:alnum:]' '\n' |
        sort | uniq -c | sort -nr
else
    echo "File does not exist!"
fi
