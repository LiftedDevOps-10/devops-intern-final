#!/bin/bash
set -euo pipefail

echo "===================================="
echo "        SYSTEM INFORMATION"
echo "===================================="

echo "Current User: $(id -un)"
echo "Effective UID: $(id -u)"
echo "Hostname: $(hostname)"
echo "Kernel Release: $(uname -r)"
echo "System Date: $(date '+%Y-%m-%dT%H:%M:%S%:z')"

echo
echo "========== DISK USAGE =============="
df -h

echo
echo "========== MEMORY USAGE ==========="
if command -v free >/dev/null 2>&1; then
    free -h
else
    echo "Memory information unavailable: free command not found."
fi

echo
echo "========== DOCKER STATUS ==========="
if ! command -v docker >/dev/null 2>&1; then
    echo "Docker: NOT INSTALLED"
elif docker info >/dev/null 2>&1; then
    echo "Docker daemon: RUNNING"
else
    echo "Docker daemon: NOT RUNNING OR NOT ACCESSIBLE"
fi

echo
echo "===================================="
echo "       SYSTEM REPORT COMPLETE"
echo "===================================="
