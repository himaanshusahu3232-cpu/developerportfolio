#!/bin/bash

# Author: Himanshu Sahu
# System Information Report

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name: Himanshu Sahu"
echo "Roll Number: 2601010301"
echo "Date: $(date)"

echo ""
echo "CPU MODEL AND CORES"
lscpu | grep -E 'Model name|^CPU\(s\):'

echo ""
echo "MEMORY INFORMATION"
free -h | awk 'NR==2 {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE"
ps aux --sort=-%cpu | head -4

echo ""
echo "======================================"
echo "Report generated successfully."
echo "======================================"
