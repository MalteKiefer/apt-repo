#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
../../scripts/upstream-deb.sh "https://github.com/jgraph/drawio-desktop/releases/download/v$version/drawio-$ARCH-$version.deb"
