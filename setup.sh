#!/bin/bash

# setup script - installs everything needed and sets up cron job

echo "Installing tools..."
sudo apt-get update
sudo apt-get install -y nmap netdiscover masscan apache2

echo "Starting apache2..."
sudo systemctl start apache2
sudo systemctl enable apache2

echo "Making scripts executable..."
chmod +x /home/vignesh/Desktop/PORT\ SCANNER/scan.sh
chmod +x /home/vignesh/Desktop/PORT\ SCANNER/update_page.sh

echo "Running first scan..."
sudo bash /home/vignesh/Desktop/PORT\ SCANNER/scan.sh

echo "Setting up cron job to run every 10 minutes..."
# add cron job
(crontab -l 2>/dev/null; echo "*/10 * * * * sudo bash /home/vignesh/Desktop/PORT\ SCANNER/scan.sh") | crontab -

echo ""
echo "Setup done!"
echo "Open browser and go to http://localhost to see results"
echo "Or on another device in same network go to http://YOUR_IP"
