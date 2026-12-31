#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=hugo_extended_${version}_linux-amd64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/gohugoio/hugo/releases/download/$tag/$file"
