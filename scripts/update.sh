#!/bin/bash
# Check for new Ubuntu LTS releases and new upstream versions. A package takes part if it has an executable
# packages/<name>/latest that prints the version, then sha256sum lines.
#   update.sh        list outdated packages
#   update.sh --pr   open a pull request per update, merge it when checks pass
set -euo pipefail
cd "$(dirname "$0")/.."
failed=0 merged=0

propose() { # branch title body command...: run the command, then PR, test and merge
  local branch=$1 title=$2 body=$3
  shift 3
  # an open or rejected update is not proposed again
  [[ -z $(gh pr list --state all --head "$branch" --json number --jq '.[]') ]] || return 0
  git switch -qc "$branch" origin/main
  "$@"
  scripts/readme.sh
  git commit -qam "$title"
  git push -q origin "$branch"
  gh pr create --head "$branch" --title "$title" --body "$body"
  # pushes made with GITHUB_TOKEN start no workflows, so start them by hand
  gh workflow run ci.yml --ref "$branch"
  gh workflow run codeql.yml --ref "$branch"
  sleep 60
  gh pr checks "$branch" --watch --required --fail-fast
  gh pr merge "$branch" --squash --delete-branch --match-head-commit "$(git rev-parse HEAD)"
}

# shellcheck disable=SC2317,SC2329 # called through try
bump() { # name version checksums
  sed -i "s/^version: .*/version: $2/" "packages/$1/nfpm.yaml"
  printf '%s\n' "$3" > "packages/$1/sha256"
}

# shellcheck disable=SC2317,SC2329 # called through try
set_ubuntu() { printf '%s\n' "$1" > ubuntu-releases; }

# run propose and record the result, without stopping the other updates
try() {
  [[ $mode == --pr ]] || return 0
  # a subshell outside of `if`, so set -e stays active in it
  set +e
  (set -e; propose "$@")
  local rc=$?
  set -e
  if [[ $rc == 0 ]]; then merged=1; else failed=1; fi
  git switch -qf main
}

mode=${1:-}

if ! releases=$(scripts/ubuntu-lts.sh); then
  failed=1
elif [[ $releases != "$(<ubuntu-releases)" ]]; then
  list=${releases//$'\n'/ }
  echo "ubuntu: $list"
  try "update/ubuntu-${list// /-}" "Test on Ubuntu $list" \
    "The supported Ubuntu LTS releases changed." set_ubuntu "$releases"
fi

for latest in packages/*/latest; do
  [[ -x $latest ]] || continue
  dir=${latest%/latest} name=$(basename "${latest%/latest}")
  if ! out=$("$latest"); then echo "$name: version check failed" >&2; failed=1; continue; fi
  version=${out%%$'\n'*}
  sums=${out#*$'\n'}
  # upstream data goes into files and commands: accept plain versions and hashes only
  if [[ ! $version =~ ^[0-9][0-9A-Za-z.+~]*$ ]] || grep -qvE '^([0-9a-f]{64}|[0-9a-f]{128})  [A-Za-z0-9._+-]+$' <<< "$sums"; then
    echo "$name: unexpected output" >&2; failed=1; continue
  fi
  current=$(sed -n 's/^version: *//p' "$dir/nfpm.yaml")
  dpkg --compare-versions "$version" gt "$current" || continue
  echo "$name: $current -> $version"
  try "update/$name-$version" "Update $name to $version" "Upstream released $name $version." \
    bump "$name" "$version" "$sums"
done

# a merge made with GITHUB_TOKEN does not trigger the push event
if [[ $merged == 1 ]]; then gh workflow run release.yml --ref main; fi
exit "$failed"
