#!/bin/bash

echo "Enter file name:"
read filename

if [ -r "$filename" ]; then
    echo "File has Read permission."
else
    echo "File does not have Read permission."
fi

if [ -w "$filename" ]; then
    echo "File has Write permission."
else
    echo "File does not have Write permission."
fi

if [ -x "$filename" ]; then
    echo "File has Execute permission."
else
    echo "File does not have Execute permission."
fi
