#!/bin/bash

# Author: Priyansh Kataria

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"
echo "Name: Priyansh Kataria"
echo "Roll Number: 2601420025"
echo "Date: $(date)"
echo ""

echo "CPU INFORMATION"
echo "CPU Model: $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
echo "Number of Cores: $(lscpu | awk -F: '/Core\(s\) per socket/ {cores=$2} /Socket\(s\)/ {sockets=$2} END {gsub(/ /,"",cores); gsub(/ /,"",sockets); print cores*sockets}')"
echo ""

echo "MEMORY INFORMATION"
free -h | awk '/^Mem:/ {print "Total Memory: "$2 "\nUsed Memory: "$3}'
echo ""

echo "TOP 3 PROCESSES BY CPU USAGE"
printf "%-8s %-25s %s\n" "PID" "COMMAND" "%CPU"
ps -eo pid,comm,%cpu --no-headers | sort -k3,3nr | head -n 3
echo ""

echo "======================================"
echo "Report generated successfully."
echo "======================================"
