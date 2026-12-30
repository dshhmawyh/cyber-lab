#!/data/data/com.termux/files/usr/bin/bash
if [ -z "$1" ]; then
  echo "usage: add example.com"
  exit 1
fi
if grep -qx "$1" domains.txt; then
  echo "$1 already exists"
else
  echo "$1" >> domains.txt
  echo "added $1"
fi
