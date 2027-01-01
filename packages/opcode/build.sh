#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=opcode_v${version}_linux_x86_64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/winfunc/opcode/releases/download/v$version/$file"
