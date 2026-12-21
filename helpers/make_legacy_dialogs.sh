#!/usr/bin/env bash
# Compile the source helper and copy only its classes, never the compile stub.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
tools="${KANNOVA_TOOLS:-$here/../../../.k39a2-tools}"
android="${ANDROID_JAR:-$tools/android-35/android.jar}"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
mkdir -p "$scratch"/{out,dex}
printf 'package com.kannova.app; class MainActivity extends android.app.Activity { AirInput airInput; AirControl air; GeckoBrowser web; } class AirInput {void cancel(){}} class AirControl {} class AirEditor39a {static void clear(AirControl c){}} class GeckoBrowser {boolean navigate(String n,int i){return false;}}\n' > "$scratch/Declarations.java"
java -jar "$tools/ecj.jar" -8 -proc:none -nowarn -bootclasspath "$android:$tools/android-15/core-lambda-stubs.jar" -d "$scratch/out" "$scratch/Declarations.java" "$here/LegacyDialogs.java"
"${ANDROID_BUILD_TOOLS:-$tools/android-15}/d8" --min-api 26 --lib "$android" --classpath "$scratch/out" --output "$scratch/dex" "$scratch/out/com/kannova/app/LegacyDialogs"*.class
java -cp "${SMALI_CP:-$tools/smali/*}" com.android.tools.smali.baksmali.Main disassemble -a 26 "$scratch/dex/classes.dex" -o "$scratch/smali"
cp "$scratch/smali/com/kannova/app/LegacyDialogs"*.smali "$here/../smali-39/com/kannova/app/"
