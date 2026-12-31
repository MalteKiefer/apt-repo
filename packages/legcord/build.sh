#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=Legcord-${version}-linux-amd64.deb ;; arm64) file=Legcord-${version}-linux-arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/legcord/legcord/releases/download/$tag/$file"
