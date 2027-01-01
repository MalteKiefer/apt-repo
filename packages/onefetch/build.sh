#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=onefetch_amd64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/o2sh/onefetch/releases/download/$version/$file"
