#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
tag=v${version//./-}
case $ARCH in
  amd64) file=Tolaria_${version}_amd64.deb ;;
  *) exit 1 ;;
esac
../../scripts/upstream-deb.sh "https://github.com/refactoringhq/tolaria/releases/download/$tag/$file"
