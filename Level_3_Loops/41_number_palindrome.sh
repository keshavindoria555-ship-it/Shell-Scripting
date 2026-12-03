#!/bin/bash
read -rp "Enter a whole number: " n
if ! [[ "$n" =~ ^[0-9]+$ ]]; then
    echo "Invalid input."
    exit 1
fi
original=$n
temp=$n
reverse=0
while (( temp > 0 )); do
    reverse=$((reverse * 10 + temp % 10))
    temp=$((temp / 10))
done
if [[ "$original" == "$reverse" ]]; then
    echo "$original is a palindrome."
else
    echo "$original is not a palindrome."
fi
