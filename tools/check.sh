#!/data/data/com.termux/files/usr/bin/bash
if [ -f "$1" ]; then
  echo "Exists: $1"
else
  echo "Not found: $1"
fi
