#!/bin/bash

LOG_FILE="$HOME/system_monitor.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

CPU_USAGE=$(top -bn1 | awk '/Cpu\(s\)/ {print 100 - $8}')
CPU_USAGE=$(printf "%.2f" "$CPU_USAGE")

MEM_USAGE=$(free | awk '/Mem:/ {printf "%.2f", $3/$2 * 100}')
DISK_USAGE=$(df / | awk 'NR==2 {print $5}')

MESSAGE="CPU: $CPU_USAGE% | Memory: $MEM_USAGE% | Disk: $DISK_USAGE"

CPU_INT=${CPU_USAGE%.*}
if [ "$CPU_INT" -gt 80 ]; then
  MESSAGE="🚨 High CPU | $MESSAGE"
fi

echo "[$TIMESTAMP] $MESSAGE" >> "$LOG_FILE"