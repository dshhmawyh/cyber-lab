#!/data/data/com.termux/files/usr/bin/bash
echo "=== Scan at $(date) ===" | tee -a scans/history.txt
for d in $(cat domains.txt); do
  ./tools/netcheck.sh "$d"
done | tee scans/multi-check.txt >> scans/history.txt
echo "--- Summary ---"
grep -E "Checking|HTTP/|server:|time:|FAILED" scans/multi-check.txt
echo "Success: $(grep -c 'HTTP/2 200' scans/multi-check.txt) / $(wc -l < domains.txt)"
