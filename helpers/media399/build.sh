#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
tools="${TOOLS:-$(realpath ../../../../toolchain/pinned-sdk)}"
sdk="$tools/android-35/android.jar"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
pkg=com/kannova/app
mkdir -p "$tmp/classes" "$tmp/dex"
java -jar "$tools/ecj.jar" -8 -proc:none -nowarn -bootclasspath "$sdk:$tools/android-15/core-lambda-stubs.jar" -d "$tmp/classes" CompileStubs.java stubs/org/mozilla/geckoview/*.java MediaFormat399.java MediaUi399.java MediaRecovery399.java MediaProvider399.java MediaLibrary399.java GracefulClose399.java
java -cp "$tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib "$sdk" --classpath "$tmp/classes" --output "$tmp/dex" "$tmp/classes/$pkg"/MediaFormat399*.class "$tmp/classes/$pkg"/MediaUi399*.class "$tmp/classes/$pkg"/MediaRecovery399*.class "$tmp/classes/$pkg"/MediaProvider399*.class "$tmp/classes/$pkg"/MediaLibrary399*.class "$tmp/classes/$pkg"/GracefulClose399*.class
java -cp "$tools/smali/*" com.android.tools.smali.baksmali.Main disassemble -a 26 "$tmp/dex/classes.dex" -o "$tmp/out"
dest="../../smali-39/$pkg"
test -s "$tmp/out/$pkg/MediaUi399.smali"
test -s "$tmp/out/$pkg/MediaRecovery399.smali"
cp "$tmp/out/$pkg"/Media*399*.smali "$tmp/out/$pkg"/GracefulClose399*.smali "$dest/"
