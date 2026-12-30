#!/data/data/com.termux/files/usr/bin/bash
for file in notes/*
do
  echo "File: $file"
  wc -l "$file"
done
