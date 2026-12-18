#!/bin/bash
set -euo pipefail
repo="$(cd "$(dirname "$0")/.." && pwd)"
fw="$repo/AppleApp/Frameworks/BitFuseShared.xcframework/macos-arm64"
bin="$(mktemp -d)/playback-settings-verify"
xcrun swiftc -module-cache-path /tmp/bitfuse-swift-module-cache -o "$bin" \
  -F "$fw" -framework BitFuseShared \
  -Xlinker -rpath -Xlinker "$fw/BitFuseShared.framework/Versions/A" \
  "$repo/scripts/settings-verify/main.swift"
for mode in missing off on; do "$bin" "$mode"; done
