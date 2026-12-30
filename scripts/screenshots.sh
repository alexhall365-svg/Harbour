#!/bin/bash
# Saves screenshots to shots/, on iPhone and iPad, in light and dark.
set -eo pipefail
cd "$(dirname "$0")/.."
xcodegen generate
xcodebuild build -project MainApp.xcodeproj -scheme MainApp -configuration Debug \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath build CODE_SIGNING_ALLOWED=NO -quiet
APP=build/Build/Products/Debug-iphonesimulator/MainApp.app
BUNDLE=$(/usr/libexec/PlistBuddy -c "Print CFBundleIdentifier" "$APP/Info.plist")
mkdir -p shots

capture() { # name, simulator pattern
  local udid look
  udid=$(python3 scripts/pick_simulator.py "$2")
  xcrun simctl bootstatus "$udid" -b
  xcrun simctl status_bar "$udid" override --time 9:41 --batteryState charged --batteryLevel 100 --wifiBars 3
  xcrun simctl install "$udid" "$APP"
  for look in light dark; do
    xcrun simctl ui "$udid" appearance "$look"
    xcrun simctl terminate "$udid" "$BUNDLE" 2>/dev/null || true
    xcrun simctl launch "$udid" "$BUNDLE"
    sleep 10
    xcrun simctl io "$udid" screenshot "shots/$1-$look.png"
  done
  xcrun simctl shutdown "$udid"
}
capture iphone '^iPhone.*Pro$'
capture ipad '^iPad Pro 13'
ls -l shots
