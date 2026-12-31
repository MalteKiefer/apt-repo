#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=pandoc-${version}-1-amd64.deb ;; arm64) file=pandoc-${version}-1-arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/jgm/pandoc/releases/download/$tag/$file"
