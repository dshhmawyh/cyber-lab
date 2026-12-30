#!/data/data/com.termux/files/usr/bin/bash
cat reports/history.csv
echo "--- Summary ---"
awk -F, '{sum += $2; ok += $3; total += $4; if (min == "" || $2 < min) min = $2; if ($2 > max) max = $2} END {print "runs:", NR, " overall avg:", sum/NR, " min:", min, " max:", max, " success:", ok "/" total}' reports/history.csv
