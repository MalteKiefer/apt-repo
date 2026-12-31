#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
../../scripts/upstream-deb.sh "https://proton.me/download/bridge/protonmail-bridge_${version}-1_amd64.deb"
