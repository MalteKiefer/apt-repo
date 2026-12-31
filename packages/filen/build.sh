#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
../../scripts/upstream-deb.sh "https://github.com/FilenCloudDienste/filen-desktop/releases/download/v$version/Filen_linux_$ARCH.deb"
