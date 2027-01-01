#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=fastfetch-linux-amd64.deb ;; arm64) file=fastfetch-linux-aarch64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/fastfetch-cli/fastfetch/releases/download/$version/$file"
