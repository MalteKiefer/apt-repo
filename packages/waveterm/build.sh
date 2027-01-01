#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=waveterm-linux-amd64-${version}.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/wavetermdev/waveterm/releases/download/v$version/$file"
