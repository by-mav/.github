# Prior live releases are scoped to the platform. Canceled and draft versions do not count.
.data | if type != "array" then error("Missing versions") else . end
| group_by(.attributes.platform)
| map(any(.[]; .attributes.appStoreState |
        IN("READY_FOR_SALE", "READY_FOR_DISTRIBUTION", "REMOVED_FROM_SALE", "DEVELOPER_REMOVED_FROM_SALE")) as $live
      | .[] | select(.attributes.appStoreState |
          IN("REJECTED","METADATA_REJECTED") or
          (($live|not) and IN("PREPARE_FOR_SUBMISSION","DEVELOPER_REJECTED","READY_FOR_REVIEW")))
      | .id | if type == "string" and length > 0 then . else error("Missing version ID") end)
