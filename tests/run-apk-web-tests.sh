#!/bin/bash
# Run inherited JS fixture tests against exact assets extracted from a given APK.
# Requires Node; theme test additionally requires system Chromium and Playwright.
set -euo pipefail
APK="$(realpath "$1")"
HERE="$(cd "$(dirname "$0")" && pwd)"
TEMP="$(mktemp -d)"
trap 'rm -rf "$TEMP"' EXIT
mkdir -p "$TEMP/tests" "$TEMP/src/main"
cp "$HERE"/{GeckoExtensionTest.js,NetworkSyncTest.js,BrowserThemeTest.js,ThemeImageTest.js,VoiceDisplay417Test.js,BridgeNavigationTest.js,Refusal418Test.js} "$TEMP/tests/"
python3 - "$APK" "$TEMP/src/main" <<'PY'
import sys, zipfile, hashlib
from pathlib import Path
with zipfile.ZipFile(sys.argv[1]) as z:
    for n in z.namelist():
        if n == 'assets/kannova-theme.js' or n == 'assets/darkreader.js' or n.startswith('assets/kannova-extension/'):
            if n.endswith('/'):continue
            # Fixed known prefix; no path traversal from ZIP input.
            rel=Path(n)
            if '..' in rel.parts or rel.is_absolute():raise ValueError(n)
            data=z.read(n)
            path=Path(sys.argv[2])/rel
            path.parent.mkdir(parents=True,exist_ok=True);path.write_bytes(data)
            print(hashlib.sha256(data).hexdigest(),n)
PY
node "$TEMP/tests/GeckoExtensionTest.js"
node "$TEMP/tests/NetworkSyncTest.js"
if [[ -n "${PLAYWRIGHT_MODULE:-}" && -n "${CHROMIUM_PATH:-}" ]]; then
  node "$TEMP/tests/BrowserThemeTest.js"
  node "$TEMP/tests/ThemeImageTest.js"
  node "$TEMP/tests/VoiceDisplay417Test.js" "$TEMP/src/main/assets"
  node "$TEMP/tests/BridgeNavigationTest.js" "$TEMP/src/main/assets/kannova-extension/bridge.js"
  node "$TEMP/tests/Refusal418Test.js" "$TEMP/src/main/assets/kannova-extension"
else
  echo "SKIP: Chromium fixtures require PLAYWRIGHT_MODULE and CHROMIUM_PATH"
fi
