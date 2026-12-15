# jq -se -f check.jq version.json detail.json attachments.json
# Do not print App Review notes, reviewer credentials, attachment URLs or device IDs.
def require($ok; $message): if $ok then . else error($message) end;
def complete($text):
  ($text | type == "string") and ($text | test("\\S")) and
  ($text | test("\\b(TODO|TBD|FIXME|placeholder)\\b"; "i") | not);

require(length == 3; "Expected a version, a review detail and attachments")
| .[0] as $v | .[1].data as $detail | .[2].data as $files
| $v.data.relationships.build.data.id as $buildId
| $v.data.attributes.versionString as $version
| ([$v.included[]? | select(.type == "builds" and .id == $buildId)][0]) as $build
| require(complete($version) and complete($buildId) and complete($build.attributes.version)
          and $build.attributes.processingState == "VALID"; "Attach a valid build before review")
| $detail.attributes as $review
| require(complete($detail.id) and complete($review.notes); "Missing App Review notes or unfinished text")
| require(($review.demoAccountRequired == false) or
          ($review.demoAccountRequired == true and complete($review.demoAccountName)
           and complete($review.demoAccountPassword)); "Check the dedicated demo account fields")
| ("review-" + $version + "-" + $build.attributes.version + ".mp4") as $name
| ($review.notes | split("\n") | map(gsub("^\\s+|\\s+$";""))) as $lines
| ["Recording", "Purpose", "Access", "Services", "Regions", "Rights", "Purchases"] as $keys
| reduce $keys[] as $key (.;
    require(any($lines[]; startswith($key + ":") and
        (ltrimstr($key + ":") | complete(.))); "Missing App Review section: " + $key))
| require(any($lines[]; startswith("Recording:") and contains($name)
        and test("\\bphysical (iPhone|iPad|Apple Watch|Apple TV|Mac|Apple Vision Pro)\\b"; "i")
        and test("(iOS|iPadOS|visionOS|watchOS|tvOS|macOS) [0-9]+\\.[0-9]+")
        and (test("simulator|emulator";"i")|not)); "Identify the physical device, OS and matching MP4")
| require(any($files[]?; .attributes.fileName == $name and
    .attributes.assetDeliveryState.state == "COMPLETE" and
    (.attributes.fileSize | type == "number" and . > 0));
    "Upload the completed recording for the selected build: " + $name)
| true
