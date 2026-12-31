#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) cpu=x86_64 ;; arm64) cpu=aarch64 ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/rustdesk/rustdesk/releases/download/$version/rustdesk-$version-$cpu.deb"
