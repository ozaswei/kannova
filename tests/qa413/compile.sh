#!/usr/bin/env bash
# Compile only the 413 Java instrumentation classes against the pinned SDK.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
sdk=${1:?Supply the absolute path to the pinned SDK}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
java -jar "$sdk/ecj.jar" -8 -proc:none -nowarn -bootclasspath "$sdk/android-35/android.jar:$sdk/android-15/core-lambda-stubs.jar" -d "$tmp" "$here"/*.java "$here/../sponsor412/SponsorVisual412Reopen.java"
test -s "$tmp/qa/kannova/SponsorVisual412Reopen.class"
echo "Build 413 Android instrumentation sources compiled"
