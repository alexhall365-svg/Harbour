#!/bin/zsh
# Builds the app and runs every test on the newest iPhone simulator installed.
set -eo pipefail
cd "$(dirname "$0")/.."
xcodegen generate
UDID=$(xcrun simctl list devices available --json | python3 -c '
import json, re, sys
found = []
for runtime, devices in json.load(sys.stdin)["devices"].items():
    m = re.search(r"iOS-(\d+)-(\d+)", runtime)
    if m:
        found += [(int(m[1]), int(m[2]), d["name"], d["udid"]) for d in devices if d["name"].startswith("iPhone")]
if not found:
    sys.exit("No iPhone simulator found. Add one in Xcode > Settings > Components.")
print(max(found)[3])')
xcodebuild test -project MainApp.xcodeproj -scheme MainApp \
  -destination "id=$UDID" -derivedDataPath build CODE_SIGNING_ALLOWED=NO -quiet
echo "All tests passed."
