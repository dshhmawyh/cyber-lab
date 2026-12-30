#!/data/data/com.termux/files/usr/bin/bash
file="backup-$(date +%F-%H%M).tar.gz"
tar -czf "$file" tools domains.txt reports/history.csv
cp "$file" ~/storage/downloads/
echo "saved $file to Download"
ls -lh "$file"
