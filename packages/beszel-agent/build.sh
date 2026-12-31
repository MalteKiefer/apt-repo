#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=beszel-agent_${version}_linux_amd64.deb ;; arm64) file=beszel-agent_${version}_linux_arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/henrygd/beszel/releases/download/$tag/$file"
