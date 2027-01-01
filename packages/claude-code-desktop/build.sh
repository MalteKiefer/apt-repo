#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=Claude-Code-Haha-${version}-Linux-x64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/NanmiCoder/cc-haha/releases/download/v$version/$file"
