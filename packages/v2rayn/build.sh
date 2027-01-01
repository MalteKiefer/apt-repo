#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=v2rayN-linux-64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/2dust/v2rayN/releases/download/$version/$file"
