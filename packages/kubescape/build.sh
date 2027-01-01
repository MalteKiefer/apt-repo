#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=kubescape_${version}_linux_amd64.deb ;; arm64) file=kubescape_${version}_linux_arm64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/kubescape/kubescape/releases/download/v$version/$file"
