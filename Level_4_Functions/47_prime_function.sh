#!/bin/bash
is_prime() {
    local n=$1
    (( n >= 2 )) || return 1
    for ((i=2; i*i<=n; i++)); do
        (( n % i != 0 )) || return 1
    done
    return 0
}
read -rp "Enter a non-negative integer: " number
if ! [[ "$number" =~ ^[0-9]+$ ]]; then echo "Invalid input."; exit 1; fi
if is_prime "$number"; then echo "$number is prime."; else echo "$number is not prime."; fi
