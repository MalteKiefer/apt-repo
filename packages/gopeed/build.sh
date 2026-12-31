#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=Gopeed-v${version}-linux-amd64.deb ;; arm64) file=Gopeed-v${version}-linux-arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/GopeedLab/gopeed/releases/download/$tag/$file"
