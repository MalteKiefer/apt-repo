#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=zoxide_${version}-1_amd64.deb ;; arm64) file=zoxide_${version}-1_arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/ajeetdsouza/zoxide/releases/download/$tag/$file"
