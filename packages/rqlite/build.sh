#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=rqlite_${version}_amd64.deb ;; arm64) file=rqlite_${version}_arm64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/rqlite/rqlite/releases/download/v$version/$file"
