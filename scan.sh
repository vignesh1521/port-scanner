#!/bin/bash

# port scanner script

OUTPUT_FILE="/var/www/html/scan_output.txt"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

# create folder if apache2 not installed yet
mkdir -p /var/www/html

echo "Scan started at: $TIMESTAMP" > $OUTPUT_FILE
echo "========================================" >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE

# step 1 - netdiscover to find devices on the network
echo "[*] Step 1: Discovering devices with Netdiscover..."
echo "--- Device Discovery (Netdiscover) ---" >> $OUTPUT_FILE
netdiscover -r 192.168.1.0/24 -P -c 3 | tee -a $OUTPUT_FILE

# grab only the IPs found by netdiscover (skip first line which is gateway)
HOSTS=$(grep -oE '192\.168\.[0-9]+\.[0-9]+' $OUTPUT_FILE | tail -n +2)
echo "[*] Found hosts: $HOSTS"

echo "" >> $OUTPUT_FILE
echo "========================================" >> $OUTPUT_FILE

# step 2 - masscan only on discovered hosts
echo "[*] Step 2: Getting open ports with Masscan..."
echo "--- Open Ports (Masscan) ---" >> $OUTPUT_FILE
for IP in $HOSTS; do
    echo "[*] Scanning $IP..."
    masscan $IP -p1-1000 --rate=5000 | tee -a $OUTPUT_FILE
done

echo "" >> $OUTPUT_FILE
echo "========================================" >> $OUTPUT_FILE

# step 3 - nmap to scan services on discovered hosts only
echo "[*] Step 3: Scanning services with Nmap..."
echo "--- Service Scan (Nmap) ---" >> $OUTPUT_FILE
for IP in $HOSTS; do
    echo "[*] Nmap scanning $IP..."
    nmap -sV -F $IP | tee -a $OUTPUT_FILE
done

echo "" >> $OUTPUT_FILE
echo "========================================" >> $OUTPUT_FILE
echo "Scan finished at: $(date "+%Y-%m-%d %H:%M:%S")" >> $OUTPUT_FILE
echo "[*] Scan finished at: $(date "+%Y-%m-%d %H:%M:%S")"

# now update the webpage
bash "$(dirname "$0")/update_page.sh"

echo "Done!"
