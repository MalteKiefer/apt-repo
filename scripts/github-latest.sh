#!/bin/bash
# Print the version of a GitHub repository's latest release, then "<sha256>  <file>"
# for each file. "@" in a file name stands for the version.
#   github-latest.sh <owner/repo> <file>...
set -euo pipefail
auth=()
if [[ -n ${GH_TOKEN:-} ]]; then auth=(-H "Authorization: Bearer $GH_TOKEN"); fi
release=$(curl -fsSL --proto '=https' --retry 3 "${auth[@]}" "https://api.github.com/repos/$1/releases/latest")
tag=$(jq -er .tag_name <<< "$release")
version=${tag#"${tag%%[0-9]*}"} # drop any prefix: v, desktop-v, core@
echo "$version"
shift
for file in "$@"; do
  file=${file//@/$version}
  jq -er --arg f "$file" '.assets[] | select(.name == $f) | "\(.digest | ltrimstr("sha256:"))  \($f)"' <<< "$release"
done
