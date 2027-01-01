#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=lantern-installer.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/getlantern/lantern/releases/download/v$version/$file"
