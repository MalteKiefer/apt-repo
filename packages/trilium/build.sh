#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=TriliumNotes-v${version}-linux-x64.deb ;; arm64) file=TriliumNotes-v${version}-linux-arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/TriliumNext/Trilium/releases/download/$tag/$file"
