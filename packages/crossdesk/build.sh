#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
tag=v$version
case $ARCH in
  amd64) file=crossdesk-linux-amd64-v${version}.deb ;;
  arm64) file=crossdesk-linux-arm64-v${version}.deb ;;
  *) exit 1 ;;
esac
../../scripts/upstream-deb.sh "https://github.com/kunkundi/crossdesk/releases/download/$tag/$file"
