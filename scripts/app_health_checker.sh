#!/bin/bash

URL="${1:-https://wisecow.local:8443}"

HTTP_STATUS=$(curl -k -s -o /dev/null -w "%{http_code}" "$URL")

echo "===== APPLICATION HEALTH CHECK ====="
echo "URL: $URL"

if [[ "$HTTP_STATUS" =~ ^2[0-9][0-9]$ ]]; then
    echo "Application Status: UP"
    echo "HTTP Status Code: $HTTP_STATUS"
else
    echo "Application Status: DOWN"
    echo "HTTP Status Code: $HTTP_STATUS"
fi

echo "===== HEALTH CHECK COMPLETED ====="
