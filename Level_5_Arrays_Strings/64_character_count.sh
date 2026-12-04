#!/bin/bash
read -rp "Enter a string: " input
vowels=0
consonants=0
numbers=0
special=0
for ((i=0; i<${#input}; i++)); do
    ch=${input:i:1}
    case "$ch" in
        [aeiouAEIOU]) ((vowels++)) ;;
        [a-zA-Z])     ((consonants++)) ;;
        [0-9])        ((numbers++)) ;;
        *)            ((special++)) ;;
    esac
done
echo "Vowels: $vowels"
echo "Consonants: $consonants"
echo "Numbers: $numbers"
echo "Special characters/spaces: $special"
