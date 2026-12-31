#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=oss-Bitwarden-${version}-amd64.deb ;; *) exit 1 ;; esac
tag=desktop-v$version
../../scripts/upstream-deb.sh "https://github.com/bitwarden/clients/releases/download/$tag/$file"
