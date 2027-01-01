#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=bottom_${version}-1_amd64.deb ;; arm64) file=bottom_${version}-1_arm64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/ClementTsang/bottom/releases/download/$version/$file"
