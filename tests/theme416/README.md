# Startup, permissions, Air Remote and palette tests on Android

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
java -jar "$sdk/ecj.jar" -8 -proc:none -nowarn -classpath "$j:$a/core-lambda-stubs.jar:$sdk/runtime/core.jar" \
  -d "$tmp/classes" tests/theme416/*.java tests/AirInputSmoke.java
mkdir "$tmp/dex"
java -cp "$sdk/runtime/r8.jar" com.android.tools.r8.D8 --lib "$j" --min-api 26 \
  --output "$tmp/dex" "$tmp"/classes/dev/kannova/themeprobe/*.class "$tmp"/classes/qa/kannova/*.class
zip -j "$tmp/probe.zip" "$tmp/dex/classes.dex"
"$a/zipalign" -f 4 "$tmp/probe.zip" "$tmp/aligned.apk"
sign_test() {
  "$a/apksigner" sign --ks "$tmp/test.jks" --ks-pass "file:$tmp/pass" --out "$2" "$1"
}
sign_test "$tmp/aligned.apk" "$tmp/probe.apk"
sign_test build/Kannova-419-edition-x86-unsigned-aligned.apk "$tmp/app.apk"
adb install --no-streaming -r "$tmp/app.apk"
adb install --no-streaming -r "$tmp/probe.apk"
adb shell am instrument -w dev.kannova.themeprobe/.Roles419
adb shell am instrument -w -e fresh yes dev.kannova.themeprobe/.StartupProbe
adb shell am instrument -w dev.kannova.themeprobe/.StartupProbe
adb shell am instrument -w -e hold yes dev.kannova.themeprobe/.StartupProbe
adb shell pm grant com.kannova.app.edition android.permission.ACCESS_COARSE_LOCATION
adb shell am instrument -w -e location yes dev.kannova.themeprobe/.StartupProbe
adb shell pm revoke com.kannova.app.edition android.permission.ACCESS_COARSE_LOCATION
adb shell am instrument -w dev.kannova.themeprobe/qa.kannova.AirInputSmoke
adb shell am instrument -w dev.kannova.themeprobe/.ThemeProbe
```

StartupProbe checks the welcome flow, the empty grid, the local launch, a paused startup website, duplicate input and restoration. The location variant sends synthetic Gecko permission requests to the installed delegate and clicks the actual consent dialog with Android coarse permission pre-granted on the emulator. It checks rejection, one-use consent, wrong origins, private sessions, mixed permission requests, navigation and expiry. It does not need a real user's location or contact a blocked site. Each successful Android run returns code -1.

AirInputSmoke uses eight disposable bookmarks and checks the Air Remote receiver, bookmark strip, dialog focus, drag, cursor, connected TV panel, audio controls and both theme pickers. For ThemeProbe expect 78 assertions with result code -1. The checks cover nine choices, theme persistence, menu colors, the floating button and three actual menu openings. Use the packaged browser tests for web content.


Roles419 uses the actual Android control panel and local pairing listener. It switches the device classification on an emulator with working local networking, decodes both generated QR images, checks private link visibility and tests TV and private-session restrictions. Use a fresh test profile. To test independent remembered roles and control messages over TLS on the host, run the following from the repository root.

```bash
out="$(mktemp -d)"
javac -d "$out" helpers/AirLinkProtocol.java tests/AirLink39Test.java tests/AirLink399Test.java tests/AirRoles419Test.java
java -ea -cp "$out" com.kannova.app.AirRoles419Test
```
