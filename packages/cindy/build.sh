#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=cindy-${version}-linux-x64-global.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/makecindy/cindy/releases/download/v$version/$file"
