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
# closed by default, the list is long; GitHub renders the table only between blank lines
count=$(set -- packages/*/nfpm.yaml; echo $#)
table="<details>
<summary>Show all $count packages</summary>

$table

</details>"
TABLE=$table awk '
  /<!-- packages:start -->/ { print; print ENVIRON["TABLE"]; skip = 1 }
  /<!-- packages:end -->/ { skip = 0 }
  !skip' README.md > README.tmp
mv README.tmp README.md
