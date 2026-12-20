#!/usr/bin/env bash
set -euo pipefail

PR_NUMBER="${PR_NUMBER:?PR_NUMBER is required}"
GITHUB_REPOSITORY="${GITHUB_REPOSITORY:?GITHUB_REPOSITORY is required}"

check_signed_commits() {
  local commits_json unsigned total
  commits_json=$(gh api "repos/${GITHUB_REPOSITORY}/pulls/${PR_NUMBER}/commits" --paginate)

  unsigned=$(echo "$commits_json" | jq -r '
    .[] | select(.commit.verification.verified != true) |
    "\(.sha[0:7]) (\(.commit.verification.reason // "unknown"))"
  ')

  if [[ -n "$unsigned" ]]; then
    echo "::error::The following commits are not verified:"
    while IFS= read -r line; do
      echo "::error::$line"
    done <<< "$unsigned"
    return 1
  fi

  total=$(echo "$commits_json" | jq 'length')
  echo "All ${total} commit(s) are verified."
  return 0
}

if ! check_signed_commits; then
  exit 1
fi

echo "All PR requirement checks passed."
