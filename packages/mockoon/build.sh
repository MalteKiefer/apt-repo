#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=mockoon-${version}.amd64.deb ;; arm64) file=mockoon-${version}.arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/mockoon/mockoon/releases/download/$tag/$file"
