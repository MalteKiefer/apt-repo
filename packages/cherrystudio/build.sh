#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=Cherry-Studio-${version}-linux-x64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/CherryHQ/cherry-studio/releases/download/v$version/$file"
