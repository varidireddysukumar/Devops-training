#!/bin/bash

echo "================================"
echo "      NETWORK DIAGNOSTIC"
echo "================================"

DOMAIN="google.com"
DNS_SERVER="1.1.1.1"

echo ""
echo "1. DNS CHECK"

if dig @"$DNS_SERVER" "$DOMAIN" +short | grep -qE '^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$'
then
    echo "DNS Resolution: SUCCESS"
else
    echo "DNS Resolution: FAILED"
fi

echo ""
echo "2. PING CHECK"

if ping -c 4 -W 3 "$DOMAIN" > /dev/null 2>&1
then
    echo "Ping: SUCCESS"
else
    echo "Ping: FAILED"
fi

echo ""
echo "3. TCP PORT CHECK"

if nc -z -v -w 5 "$DOMAIN" 443 > /dev/null 2>&1
then
    echo "TCP Port 443: OPEN / REACHABLE"
else
    echo "TCP Port 443: FAILED / UNREACHABLE"
fi

echo ""
echo "================================"
echo "      CHECK COMPLETED"
echo "================================"
