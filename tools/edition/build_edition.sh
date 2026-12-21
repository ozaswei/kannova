#!/usr/bin/env bash
set -euo pipefail
if [[ $# != 2 && $# != 3 ]];then
 echo "Usage: $0 PINNED_392_TEMPLATE_APK OUTPUT_DIRECTORY [EXACT_BUILD_411_FOR_COMPARISON]" >&2;exit 2
fi
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$HERE/../.." && pwd)"
python3 "$ROOT/tools/fetch-extensions.py"
BASE="$(realpath "$1")";DIR="$(realpath -m "$2")"
: "${SMALI_CP:?Set SMALI_CP to pinned smali 3.0.10 classpath}"
: "${ANDROID_BUILD_TOOLS:?Set ANDROID_BUILD_TOOLS to pinned Android build-tools directory}"
mkdir -p "$DIR"
TEMP="$(mktemp -d "$DIR/.edition-build.XXXXXXXX")"
trap 'rm -rf "$TEMP"' EXIT
# Source is already migrated. Never modify the original or apply a non-idempotent
# source patch on each rebuild.
java -cp "$SMALI_CP" com.android.tools.smali.smali.Main assemble -a 26 "$ROOT/smali-39" -o "$TEMP/classes3.dex"
for arch in universal x86;do
 opt=()
 if [[ "$arch" == universal ]];then
   OUT="$DIR/Kannova-413-edition-unsigned-aligned.apk"
 else
   OUT="$DIR/Kannova-413-edition-x86-unsigned-aligned.apk"; opt+=(--x86)
 fi
 python3 "$HERE/package_edition.py" --base "$BASE" --app-dex "$TEMP/classes3.dex" --assets "$ROOT/assets" --output "$TEMP/out-$arch.apk" "${opt[@]}"
 "$ANDROID_BUILD_TOOLS/zipalign" -f -P 16 4 "$TEMP/out-$arch.apk" "$TEMP/aligned-$arch.apk"
 "$ANDROID_BUILD_TOOLS/zipalign" -c -P 16 4 "$TEMP/aligned-$arch.apk"
 mv "$TEMP/aligned-$arch.apk" "$OUT"
 rm "$TEMP/out-$arch.apk"
 "$ANDROID_BUILD_TOOLS/aapt" dump badging "$OUT"|head -1 >"$DIR/$arch.identity.txt" || test "${PIPESTATUS[0]}" = 141
 grep -Fq "package: name='com.kannova.app.edition' versionCode='413' versionName='4.0'" "$DIR/$arch.identity.txt"
 sha256sum "$OUT"
done
if [[ $# == 3 ]];then
 python3 "$HERE/verify_payloads.py" --previous "$(realpath "$3")" --universal "$DIR/Kannova-413-edition-unsigned-aligned.apk" --x86 "$DIR/Kannova-413-edition-x86-unsigned-aligned.apk" --app-dex "$TEMP/classes3.dex" --report "$DIR/edition-payload-comparison.json"
fi
echo "Both aligned unsigned build 413 APKs created. Sign only with the separate durable edition key."
