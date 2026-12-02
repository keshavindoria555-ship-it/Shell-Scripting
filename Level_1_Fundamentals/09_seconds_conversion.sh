#!/bin/bash

echo "Enter total seconds:"
read total_seconds

hours=$((total_seconds / 3600))
minutes=$(((total_seconds % 3600) / 60))
seconds=$((total_seconds % 60))

echo "Hours: $hours"
echo "Minutes: $minutes"
echo "Seconds: $seconds"
