#!/bin/sh
# Adds a "## VERSION — date" section to CHANGELOG.md from the "## Release notes" of every PR
# merged into main since the newest PR the changelog already lists. Run it on a branch from main,
# merge CHANGELOG.md as its own PR, then tag that merge. Needs gh signed in to an account that sees the repo.
set -eu
version=${1:?usage: scripts/changelog.sh VERSION}
cd "$(dirname "$0")/.."
last=$(grep -o '\[#[0-9]*\]' CHANGELOG.md | tr -dc '0-9\n' | sort -n | tail -1)
entries=$(gh pr list --repo AJAmit17/luther --base main --state merged --limit 200 \
  --json number,url,body --jq ".[] | select(.number > ${last:-0}) | @base64" |
while read -r pr; do
  json=$(printf '%s' "$pr" | base64 -d)
  n=$(printf '%s' "$json" | jq -r .number) url=$(printf '%s' "$json" | jq -r .url)
  notes=$(printf '%s' "$json" | jq -r .body | scripts/release-notes.sh 2>/dev/null) || continue
  printf '%s\n' "$notes" | grep -qixE '[-* ]*none\.?' && continue
  printf '%s\n' "$notes" | sed -E '/^[[:space:]]*$/d; s/^[-*][[:space:]]*//; s|^|- |' | sed "s|\$| ([#$n]($url))|"
done)
[ -n "$entries" ] || { echo "no new release notes since #${last:-0}" >&2; exit 1; }
section=$(printf '## %s — %s\n\n%s\n' "$version" "$(date +%F)" "$entries")
# keep the title block, insert the new section before the first "## "
S="$section" awk '!done && /^## /{print ENVIRON["S"]; print ""; done=1} {print}' CHANGELOG.md > CHANGELOG.md.tmp
mv CHANGELOG.md.tmp CHANGELOG.md
echo "$section"
