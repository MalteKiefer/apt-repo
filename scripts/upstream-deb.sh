#!/bin/bash
# Take over an upstream .deb: download it, check the checksum pinned in
# the file "sha256" (SHA-256 or SHA-512) and put it into $OUT. Run from the
# package directory: upstream-deb.sh <url>
# The package stays unchanged unless a file "extra-depends" names dependencies
# that upstream forgot to declare; then they are added to its Depends field.
set -euo pipefail
url=$1 file=${1##*/}
name=$(sed -n 's/^name: *//p' nfpm.yaml)
version=$(sed -n 's/^version: *//p' nfpm.yaml)
curl -fsSL --proto '=https' --retry 3 -o "$OUT/upstream.tmp" "$url"
sum=$(awk -v f="$file" '$2 == f {print $1}' sha256)
case ${#sum} in
  64) echo "$sum  $OUT/upstream.tmp" | sha256sum -c --quiet ;;
  128) echo "$sum  $OUT/upstream.tmp" | sha512sum -c --quiet ;;
  *) echo "$name: no checksum for $file" >&2; exit 1 ;;
esac
# the server goes by these fields, so they have to be what we expect
pkg=$(dpkg-deb -f "$OUT/upstream.tmp" Package)
ver=$(dpkg-deb -f "$OUT/upstream.tmp" Version)
arch=$(dpkg-deb -f "$OUT/upstream.tmp" Architecture)
# shellcheck disable=SC2153 # ARCH comes from build.sh
if [[ $pkg != "$name" || $arch != "$ARCH" || ($ver != "$version" && $ver != "$version"[+-]*) ]]; then
  echo "$name $version $ARCH: $file is $pkg $ver $arch" >&2
  exit 1
fi
deb=$OUT/${pkg}_${ver}_$arch.deb
if [[ ! -f extra-depends ]]; then
  mv "$OUT/upstream.tmp" "$deb"
  exit
fi
tree=$(mktemp -d -p "$OUT")
trap 'rm -rf "$tree"' EXIT
dpkg-deb -R "$OUT/upstream.tmp" "$tree"
rm "$OUT/upstream.tmp"
grep -q '^Depends: ' "$tree/DEBIAN/control"
sed -i "s/^Depends: .*/&, $(<extra-depends)/" "$tree/DEBIAN/control"
# xz: every release and the server can read it, whatever the build host prefers
dpkg-deb --root-owner-group -Zxz -b "$tree" "$deb" >/dev/null
