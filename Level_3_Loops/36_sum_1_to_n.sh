#!/bin/bash
read -rp "Enter a positive integer N: " n
if ! [[ "$n" =~ ^[0-9]+$ ]] || (( n < 1 )); then
    echo "Please enter a positive whole number."
    exit 1
fi
sum=0
for ((i=1; i<=n; i++)); do
    sum=$((sum + i))
done
echo "Sum from 1 to $n = $sum"
