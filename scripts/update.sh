#!/bin/bash
# Check upstream for new versions. A package takes part if it has an executable
# packages/<name>/latest that prints "<version> <sha256>".
#   update.sh        list outdated packages
#   update.sh --pr   open a pull request per update, merge it when checks pass
set -euo pipefail
cd "$(dirname "$0")/.."
failed=0 merged=0

open_and_merge() { # name version sha256
  local branch=update/$1-$2
  # an open or rejected update is not proposed again
  [[ -z $(gh pr list --state all --head "$branch" --json number --jq '.[]') ]] || return 0
  git switch -qc "$branch" origin/main
  sed -i "s/^version: .*/version: $2/" "packages/$1/nfpm.yaml"
  printf '%s\n' "$3" > "packages/$1/sha256"
  scripts/readme.sh
  git commit -qam "Update $1 to $2"
  git push -q origin "$branch"
  gh pr create --head "$branch" --title "Update $1 to $2" --body "Upstream released $1 $2."
  # pushes made with GITHUB_TOKEN start no workflows, so start them by hand
  gh workflow run ci.yml --ref "$branch"
  gh workflow run codeql.yml --ref "$branch"
  sleep 60
  gh pr checks "$branch" --watch --required --fail-fast
  gh pr merge "$branch" --squash --delete-branch --match-head-commit "$(git rev-parse HEAD)"
}

for latest in packages/*/latest; do
  [[ -x $latest ]] || continue
  dir=${latest%/latest} name=$(basename "${latest%/latest}")
  if ! out=$("$latest"); then echo "$name: version check failed" >&2; failed=1; continue; fi
  read -r version sha256 <<< "$out"
  # upstream data goes into files and commands: accept plain versions and hashes only
  if [[ ! $version =~ ^[0-9][0-9A-Za-z.+~]*$ || ! $sha256 =~ ^[0-9a-f]{64}$ ]]; then
    echo "$name: unexpected output" >&2; failed=1; continue
  fi
  current=$(sed -n 's/^version: *//p' "$dir/nfpm.yaml")
  [[ $version != "$current" && $(printf '%s\n' "$current" "$version" | sort -V | tail -1) == "$version" ]] || continue
  echo "$name: $current -> $version"
  if [[ ${1:-} == --pr ]]; then
    # a subshell outside of `if`, so set -e stays active in it
    set +e
    (set -e; open_and_merge "$name" "$version" "$sha256")
    rc=$?
    set -e
    if [[ $rc == 0 ]]; then merged=1; else failed=1; fi
    git switch -qf main
  fi
done

# a merge made with GITHUB_TOKEN does not trigger the push event
if [[ $merged == 1 ]]; then gh workflow run release.yml --ref main; fi
exit "$failed"
