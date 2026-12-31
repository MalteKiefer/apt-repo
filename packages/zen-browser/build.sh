#!/bin/bash
# Fetch the upstream tarball for $ARCH into root/ and check the pinned checksum.
set -euo pipefail
case $ARCH in amd64) file=zen.linux-x86_64.tar.xz ;; arm64) file=zen.linux-aarch64.tar.xz ;; *) exit 1 ;; esac
version=$(sed -n 's/^version: *//p' nfpm.yaml)
rm -rf root
mkdir root
curl -fsSL --proto '=https' --retry 3 -o "root/$file" \
  "https://github.com/zen-browser/desktop/releases/download/$version/$file"
(cd root && grep -F "  $file" ../sha256 | sha256sum -c --quiet)
tar -xf "root/$file" -C root
