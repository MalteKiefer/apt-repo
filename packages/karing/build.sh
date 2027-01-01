#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
number=${version/+/.}
tag=v$number
case $ARCH in
  amd64) file=karing_${number}_linux_amd64.deb ;;
  *) exit 1 ;;
esac
../../scripts/upstream-deb.sh "https://github.com/KaringX/karing/releases/download/$tag/$file"
