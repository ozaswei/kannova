#!/usr/bin/env bash
# Generate helper smali without packaging the temporary Java declarations used at compile time.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
out="${1:-$here/../smali-39/com/kannova/app}"
tools="${KANNOVA_TOOLS:-$here/../../.k38-tools}"
android="${ANDROID_JAR:-$tools/android-35/android.jar}"
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
mkdir -p "$scratch"/{out,dex}
cat > "$scratch/Declarations.java" <<'JAVA'
package com.kannova.app;
class MainActivity extends android.app.Activity {void toast(String s){}}
class AirPanel {
    MainActivity a; AirControl c;
    void trustAction(String label,boolean primary,Runnable target) {}
    void trustNote(String s) {}
}
class AirControl {
    String phone; boolean receiver,connected;
    void close(){} void remember(){} void reconnect(){} boolean hid(){return false;}
}
class AirLink {
    static boolean hasTrusted(android.content.Context context,boolean host){return false;}
    static void forget(android.content.Context context,boolean host){}
}
JAVA
java -m jdk.compiler/com.sun.tools.javac.Main -source 8 -target 8 -bootclasspath "$android:${ANDROID_BUILD_TOOLS:-$tools/android-15}/core-lambda-stubs.jar" -d "$scratch/out" "$scratch/Declarations.java" "$here"/Air{RemoteService,TrustUi}.java
"${ANDROID_BUILD_TOOLS:-$tools/android-15}/d8" --min-api 26 --lib "$android" --classpath "$scratch/out" --output "$scratch/dex" "$scratch/out/com/kannova/app"/Air{RemoteService,TrustUi}*.class
java -cp "${SMALI_CP:-$tools/smali/*}" com.android.tools.smali.baksmali.Main disassemble -a 26 "$scratch/dex/classes.dex" -o "$scratch/smali"
install -d "$out"
cp "$scratch/smali/com/kannova/app"/Air{RemoteService,TrustUi}*.smali "$out/"
