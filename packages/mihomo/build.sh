#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=mihomo-linux-amd64-v1-v${version}.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/MetaCubeX/mihomo/releases/download/v$version/$file"
