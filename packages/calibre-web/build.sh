#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=calibre-web_${version}_v2_amd64.deb ;; arm64) file=calibre-web_${version}_V2_arm64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/janeczku/calibre-web/releases/download/$version/$file"
