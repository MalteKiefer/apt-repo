#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=activitywatch-tauri-v${version}-linux-x86_64.deb ;; arm64) file=activitywatch-tauri-v${version}-linux-aarch64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/activitywatch/activitywatch/releases/download/$tag/$file"
