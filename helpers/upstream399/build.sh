#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${TOOLS:?Use verified pinned SDK toolchain path}"
tmp="$(mktemp -d)";trap 'rm -rf "$tmp"' EXIT
sdk="$TOOLS/android-35/android.jar"
pkg=com/kannova/app
mkdir -p "$tmp/classes" "$tmp/dex"
java -jar "$TOOLS/ecj.jar" -8 -proc:none -nowarn -bootclasspath "$sdk:$TOOLS/android-15/core-lambda-stubs.jar" -d "$tmp/classes" CompileStubs.java Upstream399.java stubs/org/mozilla/geckoview/*.java
java -cp "$TOOLS/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib "$sdk" --classpath "$tmp/classes" --output "$tmp/dex" "$tmp/classes/$pkg"/Upstream399*.class
java -cp "$TOOLS/smali/*" com.android.tools.smali.baksmali.Main disassemble -a 26 "$tmp/dex/classes.dex" -o "$tmp/out"
dest="../../smali-39/$pkg"
test -s "$tmp/out/$pkg/Upstream399.smali"
rm -f "$dest"/Upstream399*.smali
cp "$tmp/out/$pkg"/Upstream399*.smali "$dest/"
