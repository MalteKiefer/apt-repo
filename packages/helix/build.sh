#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
# the tag pads the month: 25.07.1
IFS=. read -r year month patch <<< "$version"
tag=$(printf '%d.%02d' "$year" "$month")${patch:+.$patch}
case $ARCH in
  amd64) file=helix_${version}-1_amd64.deb ;;
  *) exit 1 ;;
esac
../../scripts/upstream-deb.sh "https://github.com/helix-editor/helix/releases/download/$tag/$file"
