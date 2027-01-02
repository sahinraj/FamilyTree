#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
build_dir="$(mktemp -d)"
device=""
cleanup() {
  if [[ -n "$device" ]]; then
    xcrun simctl shutdown "$device" >/dev/null 2>&1 || true
    xcrun simctl delete "$device" >/dev/null 2>&1 || true
  fi
  rm -rf "$build_dir"
}
trap cleanup EXIT
runtime="$(xcrun simctl list runtimes -j | python3 -c '
import json, sys
runtimes = [r for r in json.load(sys.stdin)["runtimes"]
            if r.get("isAvailable") and ".iOS-" in r["identifier"]]
if not runtimes:
    raise SystemExit("No available iOS simulator runtime")
print(max(runtimes, key=lambda r: tuple(map(int, r["version"].split("."))))["identifier"])
')"
device="$(xcrun simctl create 'FamilyTree regression tests' com.apple.CoreSimulator.SimDeviceType.iPhone-16-Pro "$runtime")"
xcodebuild -project "$root/FamilyRoots.xcodeproj" -scheme FamilyRoots \
  -destination "platform=iOS Simulator,id=$device" \
  -derivedDataPath "$build_dir/DerivedData" \
  -resultBundlePath "${UI_TEST_RESULTS:-$build_dir/Results.xcresult}" \
  -parallel-testing-enabled NO CODE_SIGNING_ALLOWED=YES CODE_SIGN_IDENTITY=- test "$@"
