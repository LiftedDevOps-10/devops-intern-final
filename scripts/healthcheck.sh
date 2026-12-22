#!/bin/bash
set -euo pipefail

TARGET_URL="${1:-http://localhost:8080}"

echo "===================================="
echo "        APPLICATION HEALTHCHECK"
echo "===================================="

echo "Target URL: $TARGET_URL"

if ! command -v curl >/dev/null 2>&1; then
    echo "ERROR: curl is not installed."
    exit 1
fi

if http_status=$(curl --silent --show-error \
    --output /dev/null \
    --write-out '%{http_code}' \
    --max-time 10 \
    "$TARGET_URL"); then

    if [ "$http_status" = "200" ]; then
        echo "SUCCESS: Application is healthy."
        echo "HTTP Status: $http_status"
        exit 0
    else
        echo "FAILURE: Application returned HTTP $http_status."
        exit 1
    fi
else
    echo "FAILURE: Could not connect to $TARGET_URL."
    exit 1
fi
