#!/bin/bash

# Linux Server Health Monitor
# Lesson 01 - DevOps Training

echo "================================="
echo "       SERVER HEALTH REPORT"
echo "================================="

echo ""
echo "Hostname:"
hostname

echo ""
echo "Current Date:"
date

echo ""
echo "System Uptime:"
uptime

echo ""
echo "Memory Usage:"
free -h
echo ""
echo "RAM Health Check:"

RAM_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

echo "Current RAM Usage: ${RAM_USAGE}%"

echo ""
if [ "$RAM_USAGE" -gt 70 ]; then
    echo "WARNING: High Memory Usage!"
    echo "$(date '+%Y-%m-%d %H:%M:%S') WARNING: RAM Usage ${RAM_USAGE}%" >> logs/alerts.log
else
    echo "OK: Memory Usage is Normal."
fi
ficho "Disk Usage:"
df -h /

echo ""
echo "CPU Information:"
nproc

echo ""
echo "Top Processes:"
ps aux --sort=-%cpu | head -n 6
echo ""
echo "DevOps Training - Lesson 01"
echo ""
echo "================================="
echo "          REPORT END"
echo "================================="
