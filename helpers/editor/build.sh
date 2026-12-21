#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
tools="${KANNOVA_TOOLS:?Set KANNOVA_TOOLS to the SDK toolchain directory}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/classes" "$tmp/dex"
java -jar "$tools/ecj.jar" -8 -proc:none -nowarn -bootclasspath "$tools/android-35/android.jar:$tools/android-15/core-lambda-stubs.jar" -d "$tmp/classes" "$here/"*.java
"$tools/android-15/d8" --min-api 26 --lib "$tools/android-35/android.jar" --classpath "$tmp/classes" --output "$tmp/dex" "$tmp/classes/com/kannova/app"/AirEditor39a*.class
java -cp "$tools/smali/*" com.android.tools.smali.baksmali.Main disassemble "$tmp/dex/classes.dex" -o "$tmp/smali"
cp "$tmp"/smali/com/kannova/app/AirEditor39a*.smali "$here/../../smali-39/com/kannova/app/"
