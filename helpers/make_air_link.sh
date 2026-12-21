#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
tools="${KANNOVA_TOOLS:-$here/../../.k38-tools}"
bt="${ANDROID_BUILD_TOOLS:-$tools/android-15}"
android="${ANDROID_JAR:-$tools/android-35/android.jar}"
out="${1:-$here/../smali-39/com/kannova/app}"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
mkdir -p "$scratch"/{classes,tests,dex}
java -jar "$tools/ecj.jar" -8 -proc:none -nowarn -g:none \
    -bootclasspath "$android:$bt/core-lambda-stubs.jar" -d "$scratch/classes" \
    "$here"/{AirLink,AirLinkProtocol,AirVault,AirDiscovery}.java
java -jar "$tools/ecj.jar" -8 -proc:none -nowarn -cp "$scratch/classes" -d "$scratch/tests" \
    "$here/../tests/AirLink39Test.java"
java -DlongIdle="${LONG_IDLE:-false}" -cp "$scratch/classes:$scratch/tests" com.kannova.app.AirLink39Test
java -cp "$bt/lib/d8.jar" com.android.tools.r8.D8 --release --min-api 26 --lib "$android" \
    --output "$scratch/dex" "$scratch"/classes/com/kannova/app/*.class
java -cp "${SMALI_CP:-$tools/smali/*}" com.android.tools.smali.baksmali.Main \
    disassemble -a 26 "$scratch/dex/classes.dex" -o "$scratch/smali"
install -d "$out"
rm -f "$out"/{AirLink,AirVault,AirDiscovery}*.smali
cp "$scratch"/smali/com/kannova/app/{AirLink,AirVault,AirDiscovery}*.smali "$out/"
