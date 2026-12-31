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
      # CI builds one architecture per job: runners have little disk
      if [[ -n ${ONLY_ARCH:-} && $ARCH != all && $ARCH != "$ONLY_ARCH" ]]; then continue; fi
      export ARCH
      if [[ -x build.sh ]]; then OUT=$out ./build.sh; fi
      # without "contents" build.sh delivers a finished .deb itself
      if grep -q '^contents:' nfpm.yaml; then nfpm package --packager deb --target "$out/"; fi
    done
  )
done
