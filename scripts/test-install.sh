#!/bin/bash
# Install every .deb in dist/ and run the package's test.sh, on the releases given
# as arguments or on all supported ones. Each package gets a fresh container, so
# that none finds libraries that another one pulled in.
# Failures on Debian testing and unstable only warn: they break without our doing.
set -euo pipefail
cd "$(dirname "$0")/.."
if ! ls dist/*.deb >/dev/null 2>&1; then echo "nothing to install"; exit 0; fi
docker=${DOCKER:-docker}
base=aptrepo-test-$$
trap '"$docker" rm -f "$base" >/dev/null 2>&1; "$docker" rmi -f "$base" >/dev/null 2>&1 || true' EXIT
failed=0
# Debian's names move to new releases on their own
if [[ $# -eq 0 ]]; then set -- debian:{oldstable,stable,testing,unstable}; fi
for image; do
  echo "::group::$image"
  rc=0
  "$docker" rm -f "$base" >/dev/null 2>&1 || true
  # shellcheck disable=SC2016 # expands in the container
  "$docker" run --name "$base" "docker.io/library/$image" sh -ec '
    apt-get update -qq
    # service packages call systemctl, which cannot work without a booted system
    # (diverted, so that a later systemd install does not bring the real one back)
    # systemd ships it as /bin/systemctl on oldstable and /usr/bin/systemctl later
    for p in /bin/systemctl /usr/bin/systemctl; do dpkg-divert --quiet --add --divert "$p.real" "$p"; done
    printf "#!/bin/sh\nexit 0\n" > /usr/bin/systemctl; chmod +x /usr/bin/systemctl
    # every desktop has this directory; without it xdg-desktop-menu fails in postinst
    mkdir -p /usr/share/desktop-directories'
  "$docker" commit "$base" "$base" >/dev/null
  for deb in dist/*_all.deb dist/*_amd64.deb; do
    [ -e "$deb" ] || continue
    # shellcheck disable=SC2016 # expands in the container
    "$docker" run --rm -v "$PWD/dist:/dist:ro,z" -v "$PWD/packages:/packages:ro,z" \
      -e IMAGE="$image" -e DEB="/$deb" "$base" sh -ec '
        export DEBIAN_FRONTEND=noninteractive
        name=$(dpkg-deb -f "$DEB" Package)
        # releases that lack what a package needs, one image per line
        if grep -qxF "$IMAGE" "/packages/$name/unsupported" 2>/dev/null; then exit 0; fi
        apt-get install -y -qq "$DEB" >/dev/null
        # every shipped program must find its libraries
        dpkg -L "$name" | while read -r f; do
          # musl: unused variants of node modules that ship for every C library
          case $f in *.so|*.so.*|*musl*) continue ;; esac
          [ -f "$f" ] && [ -x "$f" ] && [ ! -L "$f" ] && [ "$(head -c4 "$f" | tail -c3 | tr -d "\0")" = ELF ] || continue
          if LD_LIBRARY_PATH=$(dirname "$f") ldd "$f" 2>/dev/null | grep "not found" | grep -v "weak version" >/tmp/missing; then
            echo "$f: $(cat /tmp/missing)" >&2
            exit 1
          fi
        done
        if [ -x "/packages/$name/test.sh" ]; then "/packages/$name/test.sh"; fi
        apt-get purge -y -qq "$name" >/dev/null' || { echo "failed: $deb" >&2; rc=1; }
  done
  echo "::endgroup::"
  if [[ $rc == 0 ]]; then
    echo "ok $image"
  elif [[ $image == debian:testing || $image == debian:unstable ]]; then
    echo "::warning::install failed on $image"
  else
    echo "::error::install failed on $image"
    failed=1
  fi
done
exit "$failed"
