#!/usr/bin/env bash
# Bind the evidence check to the version actually attached to this submission.
set -euo pipefail
: "${1:?Pass an App Store review submission ID}"
dir=$(cd "$(dirname "$0")" && pwd)
items=$(asc review items-list --submission "$1" --include appStoreVersion --paginate --output json)
version=$(jq -er '[.data[].relationships.appStoreVersion.data
    | select(.type == "appStoreVersions") | .id | select(type == "string" and length > 0)] | unique
    | if length == 1 then .[0] else error("Expected one app version in this submission") end' <<<"$items")
bash "$dir/check.sh" "$version"
if [[ ${2:-} == --confirm ]]; then
  asc review submissions-submit --id "$1" --confirm
else
  echo "Read-only check complete. Use --confirm to submit after reviewing all items."
fi
