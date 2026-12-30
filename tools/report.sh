#!/data/data/com.termux/files/usr/bin/bash
./tools/scan-all.sh
echo "--- Ranking ---"
./tools/rank.sh
echo "--- Stats ---"
stats=$(awk '/^time:/ && $4 != "000" {sum += $2; n++} END {printf "%.6f %d", sum/n, n}' scans/multi-check.txt)
avg=$(echo "$stats" | cut -d' ' -f1)
ok=$(echo "$stats" | cut -d' ' -f2)
total=$(wc -l < domains.txt)
echo "average: $avg s  ok sites: $ok"
echo "$(date +%F_%H%M),$avg,$ok,$total" >> reports/history.csv
