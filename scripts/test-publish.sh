#!/bin/bash
# Run server/publish against small fake packages with curl and gh stubbed and a
# throwaway repository.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export BASE=$tmp/base WEB=$tmp/web FAKE=$tmp/releases LOG=$tmp/downloads
mkdir -p "$BASE/conf" "$WEB" "$FAKE" "$tmp/bin"
printf 'Codename: stable\nArchitectures: amd64 arm64\nComponents: main\n' > "$BASE/conf/distributions"

fake() { # name version arch [extra control line]
  mkdir -p "$tmp/pkg/DEBIAN"
  printf 'Package: %s\nVersion: %s\nArchitecture: %s\nMaintainer: t <t@test>\nDescription: t\n' "$1" "$2" "$3" \
    > "$tmp/pkg/DEBIAN/control"
  if [[ -n ${4:-} ]]; then sed -i "1a $4" "$tmp/pkg/DEBIAN/control"; fi
  dpkg-deb --root-owner-group -b "$tmp/pkg" "$FAKE/${1}_${2}_$3.deb" >/dev/null
}
fake kiefer-repo 1.0.0 all
fake tool 1.1b amd64
fake tool 1.1b arm64

cat > "$tmp/bin/curl" <<'STUB'
#!/bin/bash
while [[ $# -gt 0 ]]; do
  case $1 in -o) out=$2; shift ;; -w) code=1 ;; https://*) url=$1 ;; esac
  shift
done
if [[ $url == */releases\?* ]]; then
  (cd "$FAKE" && printf '%s\n' *.deb) | jq -R '{tag_name: ., assets: [
      {name: ., browser_download_url: ("https://test/" + .)},
      {name: "attestations.jsonl", browser_download_url: "https://test/attestations.jsonl"}]}' |
    jq -s . > "$out"
elif [[ $url == */attestations.jsonl ]]; then
  : > "$out"
else
  echo "${url##*/}" >> "$LOG"
  cp "$FAKE/${url##*/}" "$out"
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
  reprepro -b "$BASE" -A "$arch" list stable tool | grep -q ' tool 1.1b'
done

# a second run downloads and changes nothing
: > "$LOG"
[[ -z $(server/publish) ]]
[[ ! -s $LOG ]]

# only the new version is downloaded, an older one never
fake tool 1.2b amd64
fake tool 1.0b amd64
server/publish
[[ $(<"$LOG") == tool_1.2b_amd64.deb ]]
reprepro -b "$BASE" -A amd64 list stable tool | grep -q ' tool 1.2b'
# a URL in Source is dropped; a package reprepro refuses fails the run alone
fake web 1.0 amd64 "Source: https://example.org"
fake bad 1.0 amd64
# make reprepro refuse exactly this one
real=$(command -v reprepro)
cat > "$tmp/bin/reprepro" <<STUB
#!/bin/bash
if [[ "\$*" == *includedeb*bad_* ]]; then exit 1; fi
exec $real "\$@"
STUB
chmod +x "$tmp/bin/reprepro"
fake good 1.0 amd64
# a capital in the name, as AppFlowy ships it
mkdir -p "$tmp/pkg/DEBIAN"
printf 'Package: CamelCase\nVersion: 1.0\nArchitecture: amd64\nMaintainer: t <t@test>\nDescription: t\n' > "$tmp/pkg/DEBIAN/control"
dpkg-deb --nocheck --root-owner-group -b "$tmp/pkg" "$FAKE/camel_1.0_amd64.deb" >/dev/null
if server/publish; then echo "a refused package went unnoticed" >&2; exit 1; fi
reprepro -b "$BASE" -A amd64 list stable web | grep -q ' web 1.0'
reprepro -b "$BASE" -A amd64 list stable good | grep -q ' good 1.0'
reprepro -b "$BASE" -A amd64 list stable camelcase | grep -q ' camelcase 1.0'
[[ -z $(reprepro -b "$BASE" list stable bad) ]]
echo ok
