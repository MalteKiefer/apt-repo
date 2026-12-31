#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=AppFlowy-${version}-linux-x86_64.deb ;; arm64) file=AppFlowy-${version}-linux-arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/AppFlowy-IO/AppFlowy/releases/download/$tag/$file"
