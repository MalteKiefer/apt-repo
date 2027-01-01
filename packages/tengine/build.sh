#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=tengine_${version}-20261211083126.trixie_amd64.deb ;; arm64) file=tengine_${version}-20261211083126.trixie_arm64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/alibaba/tengine/releases/download/$version/$file"
