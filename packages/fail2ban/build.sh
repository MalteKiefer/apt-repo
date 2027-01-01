#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in all) file=fail2ban_${version}-1.upstream2_all.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/fail2ban/fail2ban/releases/download/$version/$file"
