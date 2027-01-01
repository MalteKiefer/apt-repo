#!/bin/bash
# Print the version of a GitHub repository's latest release, then "<sha256>  <file>"
# for each file. "@" in a file name stands for the version.
# "%" stands for the number in the tag. VERSION_SED, a sed script, turns that
# number into the version for releases whose .deb says something else than the tag.
#   github-latest.sh <owner/repo> <file>...
set -euo pipefail
auth=()
if [[ -n ${GH_TOKEN:-} ]]; then auth=(-H "Authorization: Bearer $GH_TOKEN"); fi
release=$(curl -fsSL --proto '=https' --retry 3 "${auth[@]}" "https://api.github.com/repos/$1/releases/latest")
tag=$(jq -er .tag_name <<< "$release")
number=${tag#"${tag%%[0-9]*}"} # drop any prefix: v, desktop-v, core@
version=$(sed -E "${VERSION_SED:-}" <<< "$number")
echo "$version"
shift
for file in "$@"; do
  file=${file//@/$version}
  file=${file//%/$number}
  jq -er --arg f "$file" '.assets[] | select(.name == $f) | "\(.digest | ltrimstr("sha256:"))  \($f)"' <<< "$release"
done
