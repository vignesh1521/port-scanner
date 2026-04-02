#!/bin/bash

# this script takes the scan output and puts it on the webpage

SCAN_FILE="/var/www/html/scan_output.txt"
HTML_FILE="/var/www/html/index.html"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

# read the scan output
SCAN_RESULT=$(cat $SCAN_FILE)

# write the html page
cat > $HTML_FILE << EOF
<!DOCTYPE html>
<html>
<head>
    <title>Port Scanner Results</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: monospace;
            background-color: #f9f9f8;
            color: #1a1a1a;
            padding: 2rem;
        }
        .header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding-bottom: 1rem;
            border-bottom: 1px solid #e0e0e0;
            margin-bottom: 1.5rem;
        }
        .title {
            font-family: sans-serif;
            font-size: 15px;
            font-weight: 500;
            color: #1a1a1a;
        }
        .badge {
            font-family: sans-serif;
            font-size: 11px;
            padding: 3px 8px;
            border-radius: 6px;
            background: #f0f0ee;
            color: #666;
            border: 1px solid #e0e0e0;
        }
        .meta {
            display: flex;
            gap: 1.5rem;
            margin-bottom: 1.25rem;
        }
        .meta-item {
            font-family: sans-serif;
            font-size: 12px;
            color: #888;
        }
        .meta-item span { color: #1a1a1a; font-weight: 500; }
        pre {
            background: #f0f0ee;
            border: 1px solid #e0e0e0;
            border-radius: 6px;
            padding: 1.25rem;
            font-size: 13px;
            line-height: 1.7;
            white-space: pre-wrap;
            word-break: break-word;
        }
        .footer {
            margin-top: 1rem;
            font-family: sans-serif;
            font-size: 12px;
            color: #aaa;
        }
    </style>
    <meta http-equiv="refresh" content="600">
</head>
<body>
    <div class="header">
        <span class="title">Network Port Scanner</span>
        <span class="badge">Auto-refresh: 10 min</span>
    </div>
    <div class="meta">
        <div class="meta-item">Last updated: <span>$TIMESTAMP</span></div>
        <div class="meta-item">Status: <span>done</span></div>
    </div>
    <pre>$SCAN_RESULT</pre>
    <div class="footer">Results update automatically every 10 minutes.</div>
</body>
</html>
EOF

echo "Page updated at $TIMESTAMP"
