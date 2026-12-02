#!/bin/bash

echo "===== SYSTEM INFORMATION ====="

echo "Username: $(whoami)"
echo "Hostname: $(hostname)"
echo "Current Date: $(date)"
echo "Current Directory: $(pwd)"
echo "Operating System:"
uname -o
echo "Kernel Information:"
uname -r
echo "System Architecture:"
uname -m

echo "===== END ====="
