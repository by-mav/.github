#!/usr/bin/env bash
# Read only. The CLI resolves the operator's native App Store Connect credentials.
set -euo pipefail
: "${1:?Pass an App Store version ID}"
dir=$(cd "$(dirname "$0")" && pwd)
version=$(asc versions view --version-id "$1" --include-build --output json)
detail=$(asc review details-get --version-id "$1" --output json)
review_id=$(jq -er '.data.id | select(type == "string" and length > 0)' <<<"$detail")
attachments=$(asc review attachments-list --review-detail "$review_id" --paginate --fields fileName,fileSize,assetDeliveryState --output json)
printf '%s\n' "$version" "$detail" "$attachments" | jq -se -f "$dir/check.jq" >/dev/null
echo 'App Review evidence present. Check the recording and answers before sending.'
