#!/bin/sh
# Prints the "## Release notes" section of a PR description read on stdin.
# Exits 1 when the section is missing or empty. HTML comments don't count.
notes=$(perl -0777 -ne 's/<!--.*?-->//gs; s/\r//g;
  if (/^##[ \t]+Release notes[ \t]*\n(.*?)(?=^#{1,2}[ \t]|\z)/msi) { ($n = $1) =~ s/^\s+|\s+$//g; print $n }')
if [ -z "$notes" ]; then
  echo 'The PR description needs a "## Release notes" section: one "- " line per user-visible change, or "None".' >&2
  exit 1
fi
printf '%s\n' "$notes"
