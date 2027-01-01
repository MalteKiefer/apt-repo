#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=proxypin-linux.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/wanghongenpin/proxypin/releases/download/v$version/$file"
