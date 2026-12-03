#!/bin/bash
students=("Aarav" "Priya" "Rohan" "Ananya" "Vikram" "Neha" "Arjun" "Meera" "Kabir" "Isha")
echo "Student names:"
for name in "${students[@]}"; do
    echo "$name"
done
