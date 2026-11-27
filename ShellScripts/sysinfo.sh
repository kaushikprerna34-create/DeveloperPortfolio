
#!/bin/bash
# Author: Prerna Kaushik
# Roll Number: 2601730384
# Date: 27 November 2026
# Purpose: System Information Report

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name: Prerna Kaushik"
echo "Roll Number: 2601730384"
echo "Date: $(date +%d-%m-%Y)"

echo ""
echo "CPU INFORMATION"

CPU=$(lscpu | grep "Model name" | head -1 | cut -d ':' -f2)
CORES=$(nproc)

echo "CPU Model: $CPU"
echo "Number of Cores: $CORES"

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
echo "Report generated successfully."
echo "======================================"
