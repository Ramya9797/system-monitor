#!/bin/bash

# Log file location
LOG_FILE="$HOME/system_monitor.log"

# Timestamp
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

# CPU usage
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')

# Memory usage
MEM_USAGE=$(free -m | awk 'NR==2{printf "%.2f", $3*100/$2 }')

# Disk usage
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}')

# Log output
echo "[$TIMESTAMP] CPU: $CPU_USAGE% | Memory: $MEM_USAGE% | Disk: $DISK_USAGE" >> $LOG_FILE