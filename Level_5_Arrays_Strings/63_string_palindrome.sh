#!/bin/bash
read -rp "Enter a string: " input
lower=$(printf '%s' "$input" | tr '[:upper:]' '[:lower:]')
reverse=""
for ((i=${#lower}-1; i>=0; i--)); do
    reverse+="${lower:i:1}"
done
if [[ "$lower" == "$reverse" ]]; then
    echo "The string is a palindrome."
else
    echo "The string is not a palindrome."
fi
