#!/bin/sh
# Runs as root in a container after the install.
set -eu
missing=$(find /opt/zen -type f \( -name '*.so' -o -name zen -o -name zen-bin \) \
  -exec sh -c 'LD_LIBRARY_PATH=/opt/zen ldd "$1" | grep "not found"' _ {} \; || true)
[ -z "$missing" ] || { echo "missing libraries: $missing" >&2; exit 1; }
zen-browser --version
