#!/bin/bash
read -rp "Enter a non-negative integer: " n
if ! [[ "$n" =~ ^[0-9]+$ ]]; then
    echo "Invalid input. Enter a whole number."
    exit 1
fi
factorial=1
for ((i=2; i<=n; i++)); do
    factorial=$((factorial * i))
done
echo "Factorial of $n = $factorial"
