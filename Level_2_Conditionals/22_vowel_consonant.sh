#!/bin/bash

echo "Enter a character:"
read char

if [[ "$char" =~ ^[AEIOUaeiou]$ ]]; then
    echo "$char is a Vowel"
elif [[ "$char" =~ ^[A-Za-z]$ ]]; then
    echo "$char is a Consonant"
else
    echo "Invalid input! Please enter a single alphabet."
fi
