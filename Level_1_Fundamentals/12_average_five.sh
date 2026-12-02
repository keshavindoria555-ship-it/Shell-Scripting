#!/bin/bash

echo "Enter first number:"
read a

echo "Enter second number:"
read b

echo "Enter third number:"
read c

echo "Enter fourth number:"
read d

echo "Enter fifth number:"
read e

sum=$((a + b + c + d + e))
average=$((sum / 5))

echo "Sum: $sum"
echo "Average: $average"
