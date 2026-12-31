#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=watchexec-${version}-x86_64-unknown-linux-gnu.deb ;; arm64) file=watchexec-${version}-aarch64-unknown-linux-gnu.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/watchexec/watchexec/releases/download/$tag/$file"
