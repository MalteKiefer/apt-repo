#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=headscale_${version}_linux_amd64.deb ;; arm64) file=headscale_${version}_linux_arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/juanfont/headscale/releases/download/$tag/$file"
