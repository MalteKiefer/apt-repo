#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=03_RapidRAW_v${version}_ubuntu-22.04_amd64.deb ;; arm64) file=03_RapidRAW_v${version}_ubuntu-22.04-arm_arm64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/CyberTimon/RapidRAW/releases/download/v$version/$file"
