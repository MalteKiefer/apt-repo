#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=FinceptTerminal-${version}-linux-x64.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/Fincept-Corporation/FinceptTerminal/releases/download/v$version/$file"
