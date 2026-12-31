#!/bin/bash
set -euo pipefail
version=$(sed -n 's/^version: *//p' nfpm.yaml)
case $ARCH in amd64) file=minikube_${version}-0_amd64.deb ;; arm64) file=minikube_${version}-0_arm64.deb ;; *) exit 1 ;; esac
tag=$(<tag-prefix)$version
../../scripts/upstream-deb.sh "https://github.com/kubernetes/minikube/releases/download/$tag/$file"
