#!/bin/bash
# Builds the app and runs every test on the newest iPhone simulator installed.
set -eo pipefail
cd "$(dirname "$0")/.."
xcodegen generate
UDID=$(python3 scripts/pick_simulator.py '^iPhone')
xcodebuild test -project MainApp.xcodeproj -scheme MainApp \
  -destination "id=$UDID" -derivedDataPath build CODE_SIGNING_ALLOWED=NO -quiet
echo "All tests passed."
