#!/usr/bin/env bash
# Fails if a feature with `status: release` still has an unchecked box in the
# "## Abnahme" section of its anforderung.md, or if docs/abnahme.md has one.
# Features with any other status are ignored, so ticket PRs are never blocked.
set -euo pipefail
cd "$(dirname "$0")/.."

open_boxes() { # file, section heading regex (empty = whole file)
  awk -v sec="$2" '
    sec == "" { if ($0 ~ /^- \[ \]/) print FILENAME ": " $0; next }
    /^## /    { in_sec = ($0 ~ sec) }
    in_sec && /^- \[ \]/ { print FILENAME ": " $0 }
  ' "$1"
}

failed=0
release_count=0
for f in docs/features/*/anforderung.md; do
  [ -e "$f" ] || continue
  status=$(awk '/^---$/{n++; next} n==1 && /^status:/{print $2; exit}' "$f")
  [ "$status" = "release" ] || continue
  release_count=$((release_count + 1))
  out=$(open_boxes "$f" '^## Abnahme')
  if [ -n "$out" ]; then echo "$out"; failed=1; fi
done

if [ "$release_count" -gt 0 ]; then
  out=$(open_boxes docs/abnahme.md '')
  if [ -n "$out" ]; then echo "$out"; failed=1; fi
fi

if [ "$failed" -ne 0 ]; then
  echo "Acceptance criteria are still open for a feature marked status: release." >&2
  exit 1
fi
echo "Acceptance: $release_count feature(s) marked release, nothing open."
