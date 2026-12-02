#!/bin/bash

echo "Enter first number:"
read a

echo "Enter second number:"
read b

echo "===== CALCULATOR ====="
echo "1. Addition"
echo "2. Subtraction"
echo "3. Multiplication"
echo "4. Division"

echo "Enter your choice (1-4):"
read choice

case $choice in
    1)
        echo "Addition: $((a + b))"
        ;;
    2)
        echo "Subtraction: $((a - b))"
        ;;
    3)
        echo "Multiplication: $((a * b))"
        ;;
    4)
        if [ "$b" -ne 0 ]; then
            echo "Division: $((a / b))"
        else
            echo "Error: Division by zero is not possible."
        fi
        ;;
    *)
        echo "Invalid choice! Please select between 1 and 4."
        ;;
esac
