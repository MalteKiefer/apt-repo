#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=tiny-rdm_${version}_linux_amd64_webkit2_41.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/tiny-craft/tiny-rdm/releases/download/v$version/$file"
