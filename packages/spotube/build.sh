#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=Spotube-linux-x86_64.deb ;; arm64) file=Spotube-linux-aarch64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/team-spotube/spotube/releases/download/v$version/$file"
