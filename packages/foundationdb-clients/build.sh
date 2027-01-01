#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=foundationdb-clients_${version}-1_amd64.deb ;; arm64) file=foundationdb-clients_${version}-1_aarch64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/apple/foundationdb/releases/download/$version/$file"
