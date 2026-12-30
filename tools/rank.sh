#!/data/data/com.termux/files/usr/bin/bash
awk '/^=== Checking:/ {site=$3} /^time:/ && $4 != "000" {print $2, site}' scans/multi-check.txt | sort -n
