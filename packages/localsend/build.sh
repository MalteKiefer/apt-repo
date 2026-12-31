#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) cpu=x86-64 ;; arm64) cpu=arm-64 ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/localsend/localsend/releases/download/v$version/LocalSend-$version-linux-$cpu.deb"
