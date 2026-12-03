#!/bin/bash
add() {
    local a=$1
    local b=$2
    echo $((a + b))
}
read -rp "Enter first number: " x
read -rp "Enter second number: " y
if [[ "$x" =~ ^-?[0-9]+$ && "$y" =~ ^-?[0-9]+$ ]]; then
    result=$(add "$x" "$y")
    echo "Sum = $result"
else
    echo "Please enter valid integers."
    exit 1
fi
