#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=CC-Switch-v${version}-Linux-x86_64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/farion1231/cc-switch/releases/download/v$version/$file"
