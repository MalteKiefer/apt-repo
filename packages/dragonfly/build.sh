#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=dragonfly_amd64.deb ;; arm64) file=dragonfly_arm64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/dragonflydb/dragonfly/releases/download/v$version/$file"
