#!/data/data/com.termux/files/usr/bin/bash
set -o pipefail
if [ -z "$1" ]; then
  echo "Usage: ./tools/netcheck.sh domain.com"
  exit 1
fi
echo "=== Checking: $1 ==="
echo "--- DNS ---"
nslookup "$1" 1.1.1.1
echo "--- Headers ---"
curl -sS -I -L --max-time 15 --retry 2 --retry-delay 2 --connect-timeout 5 -w "time: %{time_total}s code: %{http_code} ip: %{remote_ip}\n" "https://$1" | grep -i -E "^(HTTP|server:|content-type:|location:|time:)" || echo "FAILED: no response from $1"
echo "=== Done ==="
