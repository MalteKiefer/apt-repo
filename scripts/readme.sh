#!/bin/bash
# Rewrite the package table in README.md from packages/*/nfpm.yaml.
set -euo pipefail
export LC_ALL=C # same package order on every machine
cd "$(dirname "$0")/.."
field() { sed -n "s/^$1: *//p" "$2" | head -1; }
# shellcheck disable=SC2016 # literal backticks for Markdown
table=$(
  printf '| Package | Version | Description |\n|---|---|---|\n'
  for f in packages/*/nfpm.yaml; do
    printf '| [`%s`](%s) | %s | %s |\n' \
      "$(field name "$f")" "$(field homepage "$f")" "$(field version "$f")" "$(field description "$f")"
  done
)
TABLE=$table awk '
  /<!-- packages:start -->/ { print; print ENVIRON["TABLE"]; skip = 1 }
  /<!-- packages:end -->/ { skip = 0 }
  !skip' README.md > README.tmp
# the Ubuntu row follows the list the tests use
ubuntu=$(paste -sd, ubuntu-releases)
sed "s/^| Ubuntu | .* |$/| Ubuntu | ${ubuntu//,/, } LTS |/" README.tmp > README.md
rm README.tmp
