#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
tools=${TOOLS:-"$(realpath ../../../.k39a-tools)"}
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
sdk="$tools/android-35/android.jar"
pkg=com/kannova/app
mkdir -p "$tmp/classes" "$tmp/dex"
java -jar "$tools/ecj.jar" -8 -proc:none -nowarn -bootclasspath "$sdk:$tools/android-15/core-lambda-stubs.jar" -d "$tmp/classes" CompileStubs.java SecureRetry410.java SecureRetryAndroid410.java NavGuard39a.java NavigationPolicy39a.java SiteStorage399.java SiteStoragePolicy399.java stubs/org/mozilla/geckoview/*.java
java -cp "$tools/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib "$sdk" --classpath "$tmp/classes" --output "$tmp/dex" "$tmp/classes/$pkg"/SecureRetry410*.class "$tmp/classes/$pkg"/SecureRetryAndroid410*.class "$tmp/classes/$pkg"/NavGuard39a*.class "$tmp/classes/$pkg"/NavigationPolicy39a*.class "$tmp/classes/$pkg"/SiteStorage*.class
java -cp "$tools/smali/*" com.android.tools.smali.baksmali.Main disassemble -a 26 "$tmp/dex/classes.dex" -o "$tmp/out"
dest="../../smali-39/$pkg"
test -s "$tmp/out/$pkg/NavGuard39a.smali"
rm -f "$dest"/SecureRetry410*.smali "$dest"/SecureRetryAndroid410*.smali "$dest"/NavGuard39a*.smali "$dest"/NavigationPolicy39a*.smali "$dest"/SiteStorage*.smali
cp "$tmp/out/$pkg"/SecureRetry410*.smali "$tmp/out/$pkg"/SecureRetryAndroid410*.smali "$tmp/out/$pkg"/NavGuard39a*.smali "$tmp/out/$pkg"/NavigationPolicy39a*.smali "$tmp/out/$pkg"/SiteStorage*.smali "$dest/"
