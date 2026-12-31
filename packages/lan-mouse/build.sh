#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=lan-mouse_${version}_amd64.deb ;; arm64) file=lan-mouse_${version}_arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/feschber/lan-mouse/releases/download/$tag/$file"
