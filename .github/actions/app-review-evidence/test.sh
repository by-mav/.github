#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
fixture='[
  {"data":{"attributes":{"versionString":"1.0"},"relationships":{"build":{"data":{"id":"build"}}}},
   "included":[{"type":"builds","id":"build","attributes":{"version":"42","processingState":"VALID"}}]},
  {"data":{"id":"detail","attributes":{"demoAccountRequired":false,"notes":"Recording: review-1.0-42.mp4 on physical iPhone running iOS 26.1\nPurpose: Habitat guide\nAccess: Browse as guest\nServices: Offline\nRegions: Same worldwide\nRights: Original illustrations\nPurchases: None"}}},
  {"data":[{"attributes":{"fileName":"review-1.0-42.mp4","fileSize":101,"assetDeliveryState":{"state":"COMPLETE"}}}]}
]'
verify() {
  jq -c "$1 | .[]" <<<"$fixture" | jq -se -f check.jq >/dev/null
}
verify '.'
for mutation in \
  '.[0].data.relationships.build.data.id="other"' \
  '.[0].included[0].attributes.version="43"' \
  '.[0].included[0].attributes.processingState="INVALID"' \
  '.[1].data.attributes.demoAccountRequired=true' \
  '.[1].data.attributes.notes |= sub("physical iPhone"; "simulator")' \
  '.[1].data.attributes.notes |= sub("Same worldwide"; "TODO")' \
  '.[1].data.attributes.notes |= sub("Rights: Original illustrations"; "Rights: ")' \
  '.[2].data=[]' \
  '.[2].data[0].attributes.fileSize=0' \
  '.[2].data[0].attributes.assetDeliveryState.state="PROCESSING"'; do
  if verify "$mutation" 2>/dev/null; then
    echo "Unexpected acceptance of $mutation" >&2
    exit 1
  fi
done
versions='{"data":[
  {"id":"old","attributes":{"platform":"IOS","appStoreState":"READY_FOR_SALE"}},
  {"id":"next","attributes":{"platform":"IOS","appStoreState":"PREPARE_FOR_SUBMISSION"}},
  {"id":"retry","attributes":{"platform":"IOS","appStoreState":"REJECTED"}},
  {"id":"first","attributes":{"platform":"MAC_OS","appStoreState":"PREPARE_FOR_SUBMISSION"}}
]}'
jq -e -f versions.jq <<<"$versions" | jq -e 'sort == ["first","retry"]' >/dev/null
echo "App Review checks passed."
