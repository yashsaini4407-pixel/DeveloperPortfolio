#!/bin/bash

# Author: Yash

echo "========================================"
echo "        SYSTEM INFORMATION REPORT"
echo "========================================"
echo "Name: Yash"
echo "Roll Number: 2601010132"
echo "Date: $(date)"
echo ""

echo "CPU INFORMATION"
echo "CPU Model: $(lscpu | grep 'Model name' | cut -d: -f2 | xargs)"
echo "CPU Cores: $(nproc)"
echo ""

echo "RAM INFORMATION"
free -h
echo ""

echo "TOP 3 CPU PROCESSES"
ps aux --sort=-%cpu | head -4
echo ""

echo "Report generated successfully."
