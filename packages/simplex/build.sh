#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=simplex-desktop-ubuntu-22_04-x86_64.deb ;; arm64) file=simplex-desktop-ubuntu-22_04-aarch64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/simplex-chat/simplex-chat/releases/download/$tag/$file"
