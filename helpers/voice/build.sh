#!/bin/bash
# Build only actual helper classes; stubs are never part of the package.
set -euo pipefail
cd "$(dirname "$0")"
: "${TOOLS:?Set TOOLS to verified pinned SDK directory}"
tmp=$(mktemp -d);trap 'rm -rf "$tmp"' EXIT
sdk="$TOOLS/android-35/android.jar"; pkg=com/kannova/app
mkdir -p "$tmp/classes" "$tmp/dex"
java -jar "$TOOLS/ecj.jar" -8 -proc:none -nowarn -bootclasspath "$sdk:$TOOLS/android-15/core-lambda-stubs.jar" -d "$tmp/classes" CompileStubs.java VoicePolicy399.java VoiceControl399.java VoiceCompanion399.java VoiceMicProbe399.java VoiceProbeMeter399.java VoiceSpeakerPolicy399.java VoiceSpeakerProbe399.java VoicePeer399.java VoicePeerWire399.java stubs/org/mozilla/geckoview/*.java
java -cp "$TOOLS/android-15/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib "$sdk" --classpath "$tmp/classes" --output "$tmp/dex" "$tmp/classes/$pkg"/VoicePolicy399*.class "$tmp/classes/$pkg"/VoiceControl399*.class "$tmp/classes/$pkg"/VoiceCompanion399*.class "$tmp/classes/$pkg"/VoiceMicProbe399*.class "$tmp/classes/$pkg"/VoiceProbeMeter399*.class "$tmp/classes/$pkg"/VoiceSpeakerPolicy399*.class "$tmp/classes/$pkg"/VoiceSpeakerProbe399*.class "$tmp/classes/$pkg"/VoicePeer399*.class "$tmp/classes/$pkg"/VoicePeerWire399*.class
java -cp "$TOOLS/smali/*" com.android.tools.smali.baksmali.Main disassemble -a 26 "$tmp/dex/classes.dex" -o "$tmp/out"
for helper in VoicePolicy399 VoiceControl399 VoiceCompanion399 VoiceMicProbe399 VoiceProbeMeter399 VoiceSpeakerPolicy399 VoiceSpeakerProbe399 VoicePeer399 VoicePeerWire399; do test -s "$tmp/out/$pkg/$helper.smali"; done
dest="../../smali-39/$pkg"
rm -f "$dest"/VoicePolicy399*.smali "$dest"/VoiceControl399*.smali "$dest"/VoiceCompanion399*.smali "$dest"/VoiceMicProbe399*.smali "$dest"/VoiceProbeMeter399*.smali "$dest"/VoiceSpeakerPolicy399*.smali "$dest"/VoiceSpeakerProbe399*.smali "$dest"/VoicePeer399*.smali "$dest"/VoicePeerWire399*.smali
cp "$tmp/out/$pkg"/VoicePolicy399*.smali "$tmp/out/$pkg"/VoiceControl399*.smali "$tmp/out/$pkg"/VoiceCompanion399*.smali "$tmp/out/$pkg"/VoiceMicProbe399*.smali "$tmp/out/$pkg"/VoiceProbeMeter399*.smali "$tmp/out/$pkg"/VoiceSpeakerPolicy399*.smali "$tmp/out/$pkg"/VoiceSpeakerProbe399*.smali "$tmp/out/$pkg"/VoicePeer399*.smali "$tmp/out/$pkg"/VoicePeerWire399*.smali "$dest/"
