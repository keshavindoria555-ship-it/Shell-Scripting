#!/bin/bash

echo "Enter radius of circle:"
read radius

pi=3.14

area=$(awk "BEGIN {print $pi * $radius * $radius}")
circumference=$(awk "BEGIN {print 2 * $pi * $radius}")

echo "Area of Circle: $area"
echo "Circumference of Circle: $circumference"
