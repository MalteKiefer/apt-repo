#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=marktext-linux-${version}.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/marktext/marktext/releases/download/v$version/$file"
