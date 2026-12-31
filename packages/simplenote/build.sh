#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=Simplenote-linux-${version}-amd64.deb ;; arm64) file=Simplenote-linux-${version}-arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/Automattic/simplenote-electron/releases/download/$tag/$file"
