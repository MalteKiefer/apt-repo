#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=litestream-${version}-linux-x86_64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/benbjohnson/litestream/releases/download/v$version/$file"
