#!/bin/bash
# Print the released Ubuntu LTS versions still in standard support (five years).
set -euo pipefail
now=$(date +%Y%m)
list=$(curl -fsSL --proto '=https' --retry 3 https://changelogs.ubuntu.com/meta-release-lts |
  awk -v now="$now" '$1 == "Version:" { split($2, v, "."); if ((2000 + v[1] + 5) * 100 + v[2] > now) print v[1] "." v[2] }' |
  sort -uV)
# an empty or odd answer must not remove every release from the tests
[[ $list =~ ^([0-9]{2}\.04$'\n')*[0-9]{2}\.04$ ]] || { echo "unexpected release list: $list" >&2; exit 1; }
echo "$list"
