#!/bin/bash
read -rp "Enter a whole number: " n
if ! [[ "$n" =~ ^[0-9]+$ ]]; then
    echo "Invalid input."
    exit 1
fi
original=$n
reverse=0
while (( n > 0 )); do
    digit=$((n % 10))
    reverse=$((reverse * 10 + digit))
    n=$((n / 10))
done
echo "Reverse of $original = $reverse"
