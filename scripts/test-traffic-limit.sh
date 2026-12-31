#!/bin/bash
# Check that server/traffic-limit blocks exactly the addresses over the limit.
set -euo pipefail
cd "$(dirname "$0")/.."

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export LOG_DIR=$tmp OUT=$tmp/out LIMIT_BYTES=100 NO_RELOAD=1

entry() { # ip age-in-seconds bytes
  printf '{"ts":%s,"size":%s,"request":{"client_ip":"%s"}}\n' "$(($(date +%s) - $2))" "$3" "$1"
}
{ entry 192.0.2.1 10 60; entry 192.0.2.1 20 60; entry 192.0.2.2 10 60; entry 192.0.2.3 90000 500; echo garbage; } > "$tmp/repo.log"

server/traffic-limit > /dev/null
grep -qx '@over_limit client_ip 192.0.2.1' "$OUT"
LIMIT_BYTES=1000 server/traffic-limit > /dev/null
if grep -q over_limit "$OUT"; then echo "still blocked" >&2; exit 1; fi
echo ok
