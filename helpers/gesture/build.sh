#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
tools=${TOOLS:-"$(realpath ../../../.k39a-tools)"}
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
sdk="$tools/android-35/android.jar"
pkg=com/kannova/app
mkdir -p "$tmp/classes" "$tmp/dex"
java -jar "$tools/ecj.jar" -8 -proc:none -nowarn -bootclasspath "$sdk:$tools/android-15/core-lambda-stubs.jar" -d "$tmp/classes" CompileStubs.java AirGesture.java AirPad.java
java -cp "$tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib "$sdk" --classpath "$tmp/classes" --output "$tmp/dex" "$tmp/classes/$pkg"/AirPad*.class "$tmp/classes/$pkg"/AirGesture*.class
java -cp "$tools/smali/*" com.android.tools.smali.baksmali.Main disassemble -a 26 "$tmp/dex/classes.dex" -o "$tmp/out"
dest="../../smali-39/$pkg"
test -s "$tmp/out/$pkg/AirPad.smali"
rm -f "$dest"/AirPad*.smali "$dest"/AirGesture*.smali
cp "$tmp/out/$pkg"/AirPad*.smali "$tmp/out/$pkg"/AirGesture*.smali "$dest/"
ls "$tmp/out/$pkg"
