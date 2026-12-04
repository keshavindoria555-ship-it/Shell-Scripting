#!/bin/bash
echo "Enter log file path:"
read -r file

if [ ! -f "$file" ]; then
    echo "File does not exist!"
    exit 1
fi

echo "Monitoring $file for ERROR. Press Ctrl+C to stop."
tail -Fn0 "$file" | while IFS= read -r line
do
    if [[ "$line" == *"ERROR"* ]]; then
        echo "ALERT: ERROR found: $line"
    fi
done
