#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=OpenChamber-${version}-linux-amd64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/openchamber/openchamber/releases/download/v$version/$file"
