#!/bin/bash
# Run server/publish against dist/ with curl and gh stubbed and a throwaway repository.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export BASE=$tmp/base WEB=$tmp/web DIST=$PWD/dist
mkdir -p "$BASE/conf" "$WEB" "$tmp/bin"
printf 'Codename: stable\nArchitectures: amd64 arm64\nComponents: main\n' > "$BASE/conf/distributions"

cat > "$tmp/bin/curl" <<'STUB'
#!/bin/bash
while [[ $# -gt 0 ]]; do
  case $1 in -o) out=$2; shift ;; -w) code=1 ;; https://*) url=$1 ;; esac
  shift
done
if [[ $url == */releases/latest ]]; then
  (cd "$DIST" && printf '%s\n' *.deb attestations.jsonl) |
    jq -R '{name: ., browser_download_url: ("https://test/" + .)}' | jq -s '{assets: .}' > "$out"
elif [[ $url == */attestations.jsonl ]]; then
  : > "$out"
else
  cp "$DIST/${url##*/}" "$out"
fi
if [[ ${code:-} ]]; then printf 200; fi
STUB
# shellcheck disable=SC2016 # expands in the stub, not here
printf '#!/bin/bash\nexit "${GH_EXIT:-0}"\n' > "$tmp/bin/gh"
chmod +x "$tmp/bin/"*
export PATH=$tmp/bin:$PATH

# a failed verification publishes nothing
if GH_EXIT=1 server/publish; then echo "published without attestation" >&2; exit 1; fi
[[ -z $(reprepro -b "$BASE" list stable) ]]

server/publish
reprepro -b "$BASE" list stable | grep -q ' kiefer-repo '
[[ -f $WEB/kiefer-repo.deb ]]
for arch in amd64 arm64; do
  reprepro -b "$BASE" -A "$arch" list stable zen-browser | grep -q ' zen-browser '
done

# a second run changes nothing
[[ -z $(server/publish) ]]
echo ok
