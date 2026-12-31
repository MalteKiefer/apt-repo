#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
../../scripts/upstream-deb.sh "https://proton.me/download/pass/linux/proton-pass_${version}_amd64.deb"
