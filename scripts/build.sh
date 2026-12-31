#!/bin/bash
# Build every packages/*/nfpm.yaml into dist/. An optional build.sh next to it
# fetches or compiles the content first.
set -euo pipefail
cd "$(dirname "$0")/.."
out=$PWD/dist
rm -rf "$out"
mkdir -p "$out"
for dir in packages/*/; do
  (
    cd "$dir"
    if [[ -x build.sh ]]; then ./build.sh; fi
    nfpm package --packager deb --target "$out/"
  )
done
