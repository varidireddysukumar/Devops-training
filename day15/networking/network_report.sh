
#!/usr/bin/env bash

set -u

REPORT="network_report.txt"

echo "====================================" > "$REPORT"
echo "       NETWORK DIAGNOSTIC REPORT" >> "$REPORT"
echo "====================================" >> "$REPORT"

echo "" >> "$REPORT"
echo "DATE AND TIME" >> "$REPORT"
date >> "$REPORT"

echo "" >> "$REPORT"
echo "HOSTNAME" >> "$REPORT"
hostname >> "$REPORT"

echo "" >> "$REPORT"
echo "CURRENT USER" >> "$REPORT"
whoami >> "$REPORT"

echo "" >> "$REPORT"
echo "NETWORK INTERFACES AND IP ADDRESSES" >> "$REPORT"
ip -br addr >> "$REPORT" 2>&1

echo "" >> "$REPORT"
echo "ROUTING TABLE" >> "$REPORT"
ip route >> "$REPORT" 2>&1

echo "" >> "$REPORT"
echo "DNS CONFIGURATION" >> "$REPORT"
cat /etc/resolv.conf >> "$REPORT" 2>&1

echo "" >> "$REPORT"
echo "LISTENING PORTS" >> "$REPORT"
ss -tuln >> "$REPORT" 2>&1

echo "" >> "$REPORT"
echo "CONNECTIVITY TEST: LOOPBACK" >> "$REPORT"
if ping -c 2 -W 2 127.0.0.1 >> "$REPORT" 2>&1; then
    echo "Loopback test: SUCCESS" >> "$REPORT"
else
    echo "Loopback test: FAILED" >> "$REPORT"
fi

echo "" >> "$REPORT"
echo "CONNECTIVITY TEST: HTTPS" >> "$REPORT"
if curl -I -sS --max-time 10 https://example.com >> "$REPORT" 2>&1; then
    echo "HTTPS test: SUCCESS" >> "$REPORT"
else
    echo "HTTPS test: FAILED" >> "$REPORT"
fi

echo "" >> "$REPORT"
echo "====================================" >> "$REPORT"
echo "          REPORT COMPLETED" >> "$REPORT"
echo "====================================" >> "$REPORT"

echo "Network report created: $REPORT"

