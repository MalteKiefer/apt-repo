#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=Linux.pulsar_${version}_amd64.deb ;; arm64) file=ARM.Linux.pulsar_${version}_arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/pulsar-edit/pulsar/releases/download/$tag/$file"
