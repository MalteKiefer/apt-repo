#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=rustyfiles-linux-x86_64.deb ;; arm64) file=rustyfiles-linux-aarch64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/gelenmedya/rustyfiles/releases/download/v$version/$file"
