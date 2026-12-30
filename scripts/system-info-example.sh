#!/usr/bin/env bash
set -euo pipefail
echo '=== System Information ==='
echo "Date: $(date)"
echo "User: $(whoami)"
echo "Hostname: $(hostname)"
echo "Uptime: $(uptime -p)"
df -h / | tail -1
