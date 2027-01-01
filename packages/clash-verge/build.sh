#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=Clash.Verge_${version}_amd64.deb ;; arm64) file=Clash.Verge_${version}_arm64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/clash-verge-rev/clash-verge-rev/releases/download/v$version/$file"
