#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=anubis_${version}_amd64.deb ;; arm64) file=anubis_${version}_arm64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/TecharoHQ/anubis/releases/download/v$version/$file"
