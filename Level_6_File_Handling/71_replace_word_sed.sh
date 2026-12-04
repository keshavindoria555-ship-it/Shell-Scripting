#!/bin/bash
echo "Enter file name:"
read -r file
echo "Enter old word:"
read -r old
echo "Enter new word:"
read -r new

if [ ! -f "$file" ]; then
    echo "File does not exist!"
    exit 1
fi

sed -i.bak "s/${old//\\/\\\\}/${new//\\/\\\\}/g" "$file"
echo "Replacement complete. Original file saved as $file.bak"
