#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
../../scripts/upstream-deb.sh "https://github.com/ente/photos-desktop/releases/download/v$version/ente-$version-$ARCH.deb"
