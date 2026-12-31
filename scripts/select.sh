#!/bin/bash
# Print the packages that need a build.
#   select.sh changed <base>  touched since <base>; all if the build itself changed
#   select.sh unreleased      no GitHub release for the current version yet
set -euo pipefail
cd "$(dirname "$0")/.."
all() { for d in packages/*/; do basename "$d"; done; }
case $1 in
  changed)
    files=$(git diff --name-only "$2...HEAD")
    if grep -qE '^(scripts/(build|install-nfpm|test-install|upstream-deb)\.sh|\.github/workflows/ci\.yml|ubuntu-releases)$' <<< "$files"; then
      all
    else
      sed -n 's|^packages/\([^/]*\)/.*|\1|p' <<< "$files" | sort -u |
        while read -r name; do
          if [[ -f packages/$name/nfpm.yaml ]]; then echo "$name"; fi
        done
    fi
    ;;
  unreleased)
    tags=$(gh release list --exclude-drafts --limit 1000 --json tagName --jq '.[].tagName')
    for name in $(all); do
      version=$(sed -n 's/^version: *//p' "packages/$name/nfpm.yaml")
      grep -qxF "$name-${version//\~/_}" <<< "$tags" || echo "$name"
    done
    ;;
  *) exit 2 ;;
esac
