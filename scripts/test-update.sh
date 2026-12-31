#!/bin/bash
# Check that update.sh runs every package's "latest" from the package directory.
set -euo pipefail
cd "$(dirname "$0")/.."

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/scripts" "$tmp/packages/demo"
cp scripts/update.sh "$tmp/scripts/"
printf 'version: 1.0\n' > "$tmp/packages/demo/nfpm.yaml"
printf '#!/bin/bash\necho 2.0\nprintf "%%064d  demo.deb\\n" 0\n' > "$tmp/scripts/latest.sh"
printf '#!/bin/bash\n../../scripts/latest.sh\n' > "$tmp/packages/demo/latest"
chmod +x "$tmp/scripts/latest.sh" "$tmp/packages/demo/latest"

out=$("$tmp/scripts/update.sh")
[[ $out == "demo: 1.0 -> 2.0" ]]
echo ok
