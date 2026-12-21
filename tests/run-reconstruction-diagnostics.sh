#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
: "${TOOLS:?Set TOOLS to verified pinned SDK root}"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
openssl req -x509 -newkey rsa:2048 -nodes -keyout "$tmp/key.pem" -out "$tmp/cert.pem" -days 2 -subj '/CN=diagnostics.invalid' >/dev/null 2>&1
java -jar "$TOOLS/ecj.jar" -8 -proc:none -nowarn -bootclasspath "$TOOLS/android-35/android.jar:$TOOLS/android-15/core-lambda-stubs.jar" -d "$tmp/classes" helpers/navguard/CompileStubs.java helpers/navguard/SecureRetry410.java helpers/navguard/SecureRetryAndroid410.java helpers/navguard/NavGuard39a.java helpers/navguard/NavigationPolicy39a.java helpers/navguard/SiteStorage399.java helpers/navguard/SiteStoragePolicy399.java helpers/navguard/stubs/org/mozilla/geckoview/*.java tests/Reconstruction399DiagnosticsTest.java tests/SiteStoragePolicy399Test.java
TZ=Pacific/Auckland java -cp "$tmp/classes:$TOOLS/android-35/android.jar" com.kannova.app.Reconstruction399DiagnosticsTest "$tmp/cert.pem"

java -cp "$tmp/classes:$TOOLS/android-35/android.jar" com.kannova.app.SiteStoragePolicy399Test
