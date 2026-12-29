#!/bin/bash

LOG_FILE="system_health.log"
THRESHOLD=80

echo "===== SYSTEM HEALTH REPORT ====="
echo "Date: $(date)"
echo "Hostname: $(hostname)"

# CPU Usage
CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | cut -d. -f1)
CPU_USAGE=$((100 - CPU_IDLE))

echo "CPU Usage: ${CPU_USAGE}%"

if [ "$CPU_USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: High CPU Usage!"
fi

# Memory Usage
MEM_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')
echo "Memory Usage: ${MEM_USAGE}%"

if [ "$MEM_USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: High Memory Usage!"
fi

# Disk Usage
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: High Disk Usage!"
fi

# Running Processes
PROCESS_COUNT=$(ps -e --no-headers | wc -l)
echo "Running Processes: $PROCESS_COUNT"

echo "===== HEALTH CHECK COMPLETED ====="

{
    echo "Date: $(date)"
    echo "CPU: ${CPU_USAGE}% | Memory: ${MEM_USAGE}% | Disk: ${DISK_USAGE}% | Processes: ${PROCESS_COUNT}"
} >> "$LOG_FILE"
