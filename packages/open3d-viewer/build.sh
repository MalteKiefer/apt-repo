#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=open3d-viewer-${version}-Linux.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/isl-org/Open3D/releases/download/v$version/$file"
