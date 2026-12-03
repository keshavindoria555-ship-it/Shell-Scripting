#!/bin/bash
read -rp "Enter an integer: " n
if ! [[ "$n" =~ ^[0-9]+$ ]]; then
    echo "Enter a non-negative whole number."
    exit 1
fi
is_prime=1
if (( n < 2 )); then
    is_prime=0
else
    for ((i=2; i*i<=n; i++)); do
        if (( n % i == 0 )); then
            is_prime=0
            break
        fi
    done
fi
if (( is_prime )); then echo "$n is prime."; else echo "$n is not prime."; fi
