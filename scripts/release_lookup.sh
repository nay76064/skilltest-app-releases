#!/usr/bin/env bash
# release_lookup.sh — find a release by tag, drafts included.
#
# Draft releases are not reliably reachable through /releases/tags/{tag} (and
# therefore through `gh release view|upload <tag>`), so every lookup lists the
# releases and matches tag_name locally. Callers act on the numeric release id.
#
# Usage: release_lookup.sh <owner/repo> <tag>
#
# stdout on success: "<id>\t<draft|published>"
# exit 0  exactly one release matches
# exit 3  no release matches
# exit 2  more than one release shares the tag (delete the extras by id)
# exit 1  usage or API failure
#
# Identical copies live in both repos; tests/template-drift fails on drift.

set -euo pipefail

if [ "$#" -ne 2 ] || [ -z "${1:-}" ] || [ -z "${2:-}" ]; then
  echo "usage: release_lookup.sh <owner/repo> <tag>" >&2
  exit 1
fi

repo=$1
tag=$2
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT

# --slurp turns every page into one JSON array of pages; `add` flattens them.
if ! gh api --paginate --slurp "repos/${repo}/releases?per_page=100" >"$tmp"; then
  echo "release_lookup: 'gh api' failed for ${repo}" >&2
  exit 1
fi

matches=$(jq -r --arg tag "$tag" '
  (add // [])
  | .[]
  | select(.tag_name == $tag)
  | [.id, (if .draft then "draft" else "published" end)]
  | @tsv
' "$tmp")

count=$(printf '%s' "$matches" | grep -c . || true)
case "$count" in
  0) exit 3 ;;
  1) printf '%s\n' "$matches"; exit 0 ;;
  *)
    printf '%s\n' "$matches" >&2
    echo "release_lookup: ${count} releases share tag '${tag}' in ${repo}." >&2
    echo "release_lookup: delete the extra drafts by id, then re-run." >&2
    exit 2
    ;;
esac
