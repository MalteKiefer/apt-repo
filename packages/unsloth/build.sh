#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=Unsloth-Desktop-Ubuntu.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/unslothai/unsloth/releases/download/v$version/$file"
