#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=Stirling-PDF-linux-x86_64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/Stirling-Tools/Stirling-PDF/releases/download/v$version/$file"
