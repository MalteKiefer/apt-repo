#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=mailspring-${version}-amd64.deb ;; arm64) file=mailspring-${version}-arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/Foundry376/Mailspring/releases/download/$tag/$file"

# upstream's postrm calls apt-key, which Debian 13 no longer has, so purge fails.
# It only removes a repository this package never adds: drop it.
for deb in "$OUT"/mailspring_*_"$ARCH".deb; do
  tree=$(mktemp -d -p "$OUT")
  dpkg-deb -R "$deb" "$tree"
  rm "$tree/DEBIAN/postrm"
  dpkg-deb --root-owner-group -Zxz -b "$tree" "$deb" >/dev/null
  rm -rf "$tree"
done
