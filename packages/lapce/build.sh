#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=lapce.debian.bookworm.amd64.deb ;; arm64) file=lapce.debian.bookworm.arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/lapce/lapce/releases/download/$tag/$file"
