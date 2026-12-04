#!/bin/bash
echo "Enter word to search:"
read -r word
echo "Enter directory:"
read -r dir

if [ -d "$dir" ]; then
    grep -rn -- "$word" "$dir"
else
    echo "Directory does not exist!"
fi
