#!/bin/bash
read -rp "How many terms? " n
if ! [[ "$n" =~ ^[0-9]+$ ]] || (( n < 1 )); then
    echo "Enter a positive whole number."
    exit 1
fi
a=0
b=1
for ((i=1; i<=n; i++)); do
    printf "%s" "$a"
    (( i < n )) && printf " "
    next=$((a + b))
    a=$b
    b=$next
done
echo
