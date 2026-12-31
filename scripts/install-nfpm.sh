#!/bin/bash
# Install the pinned nfpm into the directory given as $1.
set -euo pipefail
version=2.49.2
sha256=494554fc9105c0bcea5c5e8e6cb9b4ac155ff5b22f27501c9e9e8d8803ca1c15
tmp=$(mktemp)
curl -fsSL --proto '=https' -o "$tmp" \
  "https://github.com/goreleaser/nfpm/releases/download/v$version/nfpm_${version}_Linux_x86_64.tar.gz"
echo "$sha256  $tmp" | sha256sum -c --quiet
mkdir -p "$1"
tar -xzf "$tmp" -C "$1" nfpm
rm "$tmp"
