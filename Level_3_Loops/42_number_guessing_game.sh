#!/bin/bash
secret=$((RANDOM % 100 + 1))
attempts=0
echo "Guess the number between 1 and 100."
while true; do
    read -rp "Your guess: " guess
    if ! [[ "$guess" =~ ^[0-9]+$ ]] || (( guess < 1 || guess > 100 )); then
        echo "Enter a whole number from 1 to 100."
        continue
    fi
    ((attempts++))
    if (( guess < secret )); then
        echo "Too low. Try again."
    elif (( guess > secret )); then
        echo "Too high. Try again."
    else
        echo "Correct! You guessed it in $attempts attempt(s)."
        break
    fi
done
