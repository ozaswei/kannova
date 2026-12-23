# Main Control palette test on Android

Use a disposable x86_64 Android emulator. This instrumentation launches the app, changes settings and clears the active website's theme override. Use only test data. Sign both packages with the same temporary test certificate. Keep the Edition key away from instrumentation.

Run the following from the project root after building. Use a new temporary directory.

```bash
set -eu
umask 077
sdk="${KANNOVA_TOOLS:-$PWD/.k39a-tools}"
a="$sdk/android-15"
j="$sdk/android-36/android.jar"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
openssl rand -hex 20 > "$tmp/pass"
keytool -genkeypair -keystore "$tmp/test.jks" -alias test -dname CN=Test \
  -keyalg RSA -validity 10 -storepass:file "$tmp/pass"
"$a/aapt2" link -I "$j" --manifest tests/theme416/AndroidManifest.xml -o "$tmp/probe.zip"
java -jar "$sdk/ecj.jar" -8 -proc:none -nowarn -classpath "$j" \
  -d "$tmp/classes" tests/theme416/ThemeProbe.java tests/AirInputSmoke.java
mkdir "$tmp/dex"
java -cp "$sdk/runtime/r8.jar" com.android.tools.r8.D8 --lib "$j" --min-api 26 \
  --output "$tmp/dex" "$tmp"/classes/dev/kannova/themeprobe/*.class "$tmp"/classes/qa/kannova/*.class
zip -j "$tmp/probe.zip" "$tmp/dex/classes.dex"
"$a/zipalign" -f 4 "$tmp/probe.zip" "$tmp/aligned.apk"
sign_test() {
  "$a/apksigner" sign --ks "$tmp/test.jks" --ks-pass "file:$tmp/pass" --out "$2" "$1"
}
sign_test "$tmp/aligned.apk" "$tmp/probe.apk"
sign_test build/Kannova-417-edition-x86-unsigned-aligned.apk "$tmp/app.apk"
adb install --no-streaming -r "$tmp/app.apk"
adb install --no-streaming -r "$tmp/probe.apk"
adb shell am instrument -w dev.kannova.themeprobe/qa.kannova.AirInputSmoke
adb shell am instrument -w dev.kannova.themeprobe/.ThemeProbe
```

The first run uses eight disposable bookmarks and checks the Air Remote receiver, bookmark strip, dialog focus, drag, cursor, connected TV panel, audio controls and both theme pickers. For the second run expect 78 assertions with result code -1. The checks cover nine choices, theme persistence, menu colors, the floating button and three actual menu openings. Use the packaged browser tests for web content.
