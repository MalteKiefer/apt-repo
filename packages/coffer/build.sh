#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in all) file=coffer_${version}_all.deb ;; *) exit 1 ;; esac
../../scripts/upstream-deb.sh "https://github.com/MalteKiefer/coffer/releases/download/v$version/$file"
