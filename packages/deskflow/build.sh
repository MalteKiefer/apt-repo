#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
number=${version%.0}
tag=v$number
case $ARCH in
  amd64) file=deskflow-${number}-debian-trixie-x86_64.deb ;;
  arm64) file=deskflow-${number}-debian-trixie-aarch64.deb ;;
  *) exit 1 ;;
esac
../../scripts/upstream-deb.sh "https://github.com/deskflow/deskflow/releases/download/$tag/$file"
