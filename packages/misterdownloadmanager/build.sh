#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=MisterDownloadManager-${version}-linux-x86_64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/anefzaoui/misterdownloadmanager/releases/download/v$version/$file"
