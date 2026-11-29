#!/usr/bin/env bash
# Build DeskRise for Intel and Apple silicon, sign it ad hoc and zip it for a GitHub release.
# Usage: scripts/release.sh 1.0.0
# It doesn't publish anything; upload dist/DeskRise-<version>.zip yourself.
set -euo pipefail

version=${1:?usage: scripts/release.sh <version>}
root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"

if command -v xcodegen >/dev/null; then
  xcodegen generate --quiet
fi

xcodebuild -project DeskRise.xcodeproj -scheme DeskRise -configuration Release \
  -derivedDataPath build ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
  MARKETING_VERSION="$version" clean build | grep -E "error:|BUILD" || true

app=build/Build/Products/Release/DeskRise.app
[ -d "$app" ] || { echo "Build failed: $app is missing" >&2; exit 1; }

# Apple silicon needs a signature; without a Developer ID that is an ad hoc one.
codesign --force --deep --sign - "$app"

mkdir -p dist
zip="dist/DeskRise-$version.zip"
rm -f "$zip"
ditto -c -k --keepParent "$app" "$zip"

echo "Architectures: $(lipo -archs "$app/Contents/MacOS/DeskRise")"
echo "Size: $(du -sh "$app" | cut -f1)"
echo "Wrote $zip"
shasum -a 256 "$zip"
