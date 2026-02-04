#!/bin/bash

BASE_DIR=$(cd "$(dirname "$0")/.." && pwd)

DATE=$(date +%F)

mkdir -p $BASE_DIR/archive

tar -czvf $BASE_DIR/archive/logs_$DATE.tar.gz $BASE_DIR/logs/*

> $BASE_DIR/logs/system.log

echo "Logs archived successfully"

