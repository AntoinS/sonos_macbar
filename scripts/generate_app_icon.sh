#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

OUTPUT_DIR="$(mktemp -d "${TMPDIR:-/tmp}/sonos-macbar-icon.XXXXXX")"
trap 'rm -rf "$OUTPUT_DIR"' EXIT

xcrun actool Resources/AppIcon.icon \
    --compile "$OUTPUT_DIR" --app-icon AppIcon \
    --platform macosx --target-device mac --minimum-deployment-target 14.0 \
    --standalone-icon-behavior all \
    --output-partial-info-plist "$OUTPUT_DIR/Info.plist" \
    --output-format human-readable-text --warnings --notices

if [[ $# -gt 0 ]]; then
    cp "$OUTPUT_DIR/AppIcon.icns" "$OUTPUT_DIR/Assets.car" "$1/"
else
    cp "$OUTPUT_DIR/AppIcon.icns" "${SONOS_MACBAR_APP_ICON_OUTPUT:-Resources/AppIcon/app-icon.icns}"
fi
