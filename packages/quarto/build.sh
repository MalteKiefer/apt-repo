#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=quarto-${version}-linux-amd64.deb ;; arm64) file=quarto-${version}-linux-arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/quarto-dev/quarto-cli/releases/download/$tag/$file"
