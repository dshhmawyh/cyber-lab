#!/data/data/com.termux/files/usr/bin/bash
if [ -z "$1" ]; then
  echo "usage: remove example.com"
  exit 1
fi
if grep -qx "$1" domains.txt; then
  grep -vx "$1" domains.txt > domains.tmp
  mv domains.tmp domains.txt
  echo "removed $1"
else
  echo "$1 not found"
fi
