#!/bin/bash

THRESHOLD=80

DISK_USAGE=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Current Disk Usage: $DISK_USAGE%"

if [ "$DISK_USAGE" -ge "$THRESHOLD" ]
then
    echo "WARNING: Disk usage is high!"
else
    echo "Disk usage is normal."
fi
