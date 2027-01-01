#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=Kazumi_linux_${version}_amd64.deb ;; arm64) file=Kazumi_linux_${version}_arm64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/Predidit/Kazumi/releases/download/$version/$file"
