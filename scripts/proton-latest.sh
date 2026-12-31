#!/bin/bash
# Print the newest fully rolled out stable version of a Proton .deb, then
# "<sha512>  <file>" as published in Proton's feed.
#   proton-latest.sh <feed path>
set -euo pipefail
curl -fsSL --proto '=https' --retry 3 "https://proton.me/download/$1/version.json" |
  jq -er '[.Releases[] | select(.CategoryName == "Stable" and (.RolloutPercentage // .RolloutProportion) == 1)]
    | max_by(.Version | split(".") | map(tonumber))
    | .Version, (.File[] | select(.Url | endswith(".deb")) | "\(.Sha512CheckSum)  \(.Url | split("/") | last)")'
