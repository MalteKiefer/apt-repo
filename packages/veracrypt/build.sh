#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=veracrypt-${version}-Debian-13-amd64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/veracrypt/VeraCrypt/releases/download/VeraCrypt_$version/$file"
