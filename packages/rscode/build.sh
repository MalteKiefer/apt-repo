#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=RSCode-${version}-linux-x64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/rokartur/rscode/releases/download/v$version/$file"
