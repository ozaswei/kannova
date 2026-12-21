#!/usr/bin/env bash
# Rebuild the motion implementation and exercise its synthetic sensor traces.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
out="${1:-$here/../smali-39/com/kannova/app}"
tools="${KANNOVA_TOOLS:-$here/../../.k38-tools}"
android="${ANDROID_JAR:-$tools/android-35/android.jar}"
bt="${ANDROID_BUILD_TOOLS:-$tools/android-15}"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
mkdir -p "$scratch"/{out,dex}
java -m jdk.compiler/com.sun.tools.javac.Main -source 8 -target 8 \
    -bootclasspath "$android:$bt/core-lambda-stubs.jar" -d "$scratch/out" "$here"/AirMotion{,Math}.java
java -m jdk.compiler/com.sun.tools.javac.Main -cp "$scratch/out" -d "$scratch/out" \
    "$here"/../tests/AirMotionMathTest.java
java -cp "$scratch/out" com.kannova.app.AirMotionMathTest
java -cp "$bt/lib/d8.jar" com.android.tools.r8.D8 --min-api 26 --lib "$android" \
    --output "$scratch/dex" "$scratch/out/com/kannova/app"/AirMotion{,Math}{,\$*}.class
java -cp "${SMALI_CP:-$tools/smali/*}" com.android.tools.smali.baksmali.Main \
    disassemble -a 26 "$scratch/dex/classes.dex" -o "$scratch/smali"
install -d "$out"
cp "$scratch/smali/com/kannova/app"/AirMotion*.smali "$out/"
