#!/bin/bash
# Build packages/<name> into dist/ for every name given as argument. An optional
# build.sh next to nfpm.yaml fetches or compiles the content for $ARCH first.
set -euo pipefail
cd "$(dirname "$0")/.."
out=$PWD/dist
rm -rf "$out"
mkdir -p "$out"
for name in "$@"; do
  (
    cd "packages/$name"
    # one build per line of "arches", or one for packages that set arch in nfpm.yaml
    arches=all
    if [[ -f arches ]]; then arches=$(<arches); fi
    for ARCH in $arches; do
      export ARCH
      if [[ -x build.sh ]]; then ./build.sh; fi
      nfpm package --packager deb --target "$out/"
    done
  )
done
