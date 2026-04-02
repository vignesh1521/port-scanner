# Automated Port Scanner

A simple automated network scanner that finds devices, scans open ports, and shows results on a webpage. Updates every 10 minutes.

---

## Tools Used

| Tool | Purpose |
|---|---|
| Netdiscover | Find devices on the network |
| Masscan | Get open ports fast |
| Nmap | Scan services on discovered hosts |
| Apache2 | Host the results as a webpage |

---

## Files

```
PORT SCANNER/
├── setup.sh        - installs tools and sets up cron job
├── scan.sh         - runs all scans and updates the webpage
├── update_page.sh  - writes scan results into the HTML page
├── index.html      - the webpage shown in browser
└── README.md       - this file
```

---

## How to Use

### Step 1 - Run setup (first time only)

```bash
sudo bash setup.sh
```

This will:
- Install nmap, netdiscover, masscan, apache2
- Start the Apache2 server
- Run the first scan
- Set up a cron job to scan every 10 minutes

### Step 2 - Open browser

```
http://localhost
```

Or from another device on the same network:

```
http://<your-ip-address>
```

### Step 3 - Run scan manually (optional)

```bash
sudo bash scan.sh
```

---

## How It Works

1. **Netdiscover** scans the network and finds active devices
2. **Masscan** scans ports 1-1000 on only the discovered devices
3. **Nmap** does a service version scan on those devices
4. Results are saved to `/var/www/html/scan_output.txt`
5. The webpage is updated with the latest results and timestamp
6. Cron job repeats this every 10 minutes automatically

---

## Requirements

- Linux (tested on Kali Linux)
- Run as root / sudo
- Connected to a local network (192.168.1.0/24)
