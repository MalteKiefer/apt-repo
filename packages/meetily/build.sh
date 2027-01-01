#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=meetily_${version}_amd64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/Zackriya-Solutions/meetily/releases/download/v$version/$file"
