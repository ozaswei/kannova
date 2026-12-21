#!/usr/bin/env bash
# Run offline regression fixtures from the repository. A browser is optional.
set -euo pipefail
cd "$(dirname "$0")/.."
TOOLS="${KANNOVA_TOOLS:-$PWD/.k39a-tools}"
python3 tools/fetch-extensions.py --sources
tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
(cd upstream-source && sha256sum -c SHA256SUMS)
python3 tests/verify_upstream399.py
temp="$tmpdir/test-modules"
mkdir "$temp"
java -jar "$TOOLS/ecj.jar" -8 -proc:none -nowarn -d "$temp" helpers/navguard/NavigationPolicy39a.java ad-checks/test/AdNavigation413Test.java tests/NavigationPolicy39aTest.java
java -cp "$temp" com.kannova.app.AdNavigation413Test
java -cp "$temp" com.kannova.app.NavigationPolicy39aTest
node ad-checks/test/EarlyFilter413Test.js assets/kannova-extension
node ad-checks/test/CompareEarly.js assets/kannova-extension ad-checks > "$temp/compared"
cmp "$temp/compared" ad-checks/evidence/compareearly.jsonl
node tests/AdvancedFilter39aTest.js
node tests/FilterSponsor399Test.js
node tests/FilterCostTest.js assets/kannova-extension/background.js
unzip -qo assets/upstream-extensions/ublock-origin-1.77.4.xpi 'js/*.js' 'lib/*.js' 'assets/*' -d "$temp/parser"
echo '{"type":"module"}' > "$temp/parser/package.json"
node ad-checks/test/VerifyPreset.mjs "$temp/parser" ad-checks/preset
tar -xOf upstream-source/ublock-origin-1.77.4-source.tar.gz --wildcards '*/platform/nodejs/index.js' > "$temp/parser/index.js"
npm_lifecycle_event=build node ad-checks/test/NetworkEngine.mjs "$temp/parser" ad-checks >"$temp/replaylog"
cmp "$temp/replaylog" ad-checks/evidence/engine.jsonl
python3 ad-checks/test/VerifyAdEvidence.py
node tests/BridgeNavigationTest.js assets/kannova-extension/bridge.js
if [[ -n "${CHROMIUM_PATH:-}" ]]; then
    node tests/CosmeticFilter39aTest.js
else
    echo 'Cosmetic browser fixtures skipped. Set CHROMIUM_PATH and install Playwright to include them.'
fi
