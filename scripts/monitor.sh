#!/bin/bash

BASE_DIR=$(cd "$(dirname "$0")/.." && pwd)

DATE=$(date "+%F %T")

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}')
MEM=$(free | awk '/Mem/ {printf "%.2f", $3/$2 * 100}')
DISK=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

echo "$DATE CPU:$CPU% MEM:$MEM% DISK:$DISK%" >> $BASE_DIR/logs/system.log

if [ $DISK -gt 80 ]; then
  echo "$DATE Disk high: $DISK%" >> $BASE_DIR/alerts/disk_alert.txt
fi

