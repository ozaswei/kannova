#!/usr/bin/env bash
# Usage: KANNOVA_TOOLS=/path/to/sdk bash tests/updates/build-fixtures.sh /path/to/unsigned.apk /tmp/new-dir
set -euo pipefail
umask 077
cd "$(dirname "$0")/../.."
sdk="${KANNOVA_TOOLS:-$PWD/.k39a-tools}"
tools="$sdk/android-15"
platform="$sdk/android-36/android.jar"
out="$2"
mkdir "$out"
mkdir "$out/classes"
java -jar "$sdk/ecj.jar" -8 -proc:none -encoding UTF-8 \
    -bootclasspath "$platform:$tools/core-lambda-stubs.jar" \
    -d "$out/classes" android/java/com/kannova/app/updates/*.java tests/updates/*.java
unzip -p "$1" classes4.dex > "$out/classes.dex"
java -cp "$sdk/runtime/r8.jar" com.android.tools.r8.D8 --min-api 26 --lib "$platform" \
    --classpath "$out/classes" --output "$out/tests.jar" \
    "$out/classes/com/kannova/app/updates/"{Harness*,ReleaseTest*}.class
unzip -p "$out/tests.jar" classes.dex > "$out/classes2.dex"
(cd "$out" && zip -q tests-all.jar classes.dex classes2.dex)
# Both fixture signing keys are disposable. Never load a production key.
export QA_PASS="$(openssl rand -hex 24)"
for key in local foreign; do
    keytool -genkeypair -alias qa -keyalg RSA -keysize 2048 -keystore "$out/$key.p12" \
        -storetype PKCS12 -storepass:env QA_PASS -keypass:env QA_PASS -validity 2 -dname CN=Fixture
done
make_apk() {
    local version="$1" key="$2" name="$3" payload="$4"
    cat > "$out/AndroidManifest.xml" <<XML
<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.kannova.qa414"
          android:versionCode="$version" android:versionName="Fixture">
    <uses-sdk android:minSdkVersion="26" android:targetSdkVersion="34"/>
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>
    <uses-permission android:name="android.permission.REQUEST_INSTALL_PACKAGES"/>
    <uses-permission android:name="android.permission.UPDATE_PACKAGES_WITHOUT_USER_ACTION"/>
    <application android:label="Updater fixture" android:theme="@android:style/Theme.Material.NoActionBar">
        <activity android:name="com.kannova.app.updates.Harness" android:exported="true"/>
        <receiver android:name="com.kannova.app.updates.InstallResult" android:exported="false"/>
    </application>
</manifest>
XML
    "$tools/aapt2" link -I "$platform" --manifest "$out/AndroidManifest.xml" -o "$out/base.apk"
    python3 - "$out" "$payload" <<'PY'
import hashlib, json, pathlib, sys, zipfile
folder = pathlib.Path(sys.argv[1])
assets = []
with zipfile.ZipFile(folder/'base.apk', 'a') as apk:
    for dex in ('classes.dex', 'classes2.dex'):
        apk.write(folder/dex, dex)
    if sys.argv[2]:
        blob = (folder/sys.argv[2]).read_bytes()
        apk.writestr('assets/candidate.apk', blob)
        name = 'Kannova-415-edition.apk'
        assets.append(dict(state='uploaded', name=name, size=len(blob),
            digest='sha256:'+hashlib.sha256(blob).hexdigest(),
            browser_download_url='https://github.com/ozaswei/kannova/releases/download/test/'+name))
    apk.writestr('assets/release.json', json.dumps(dict(draft=False, prerelease=False,
        body='Fixture release notes', assets=assets)))
PY
    "$tools/zipalign" -f 4 "$out/base.apk" "$out/staged.apk"
    "$tools/apksigner" sign --ks "$out/$key.p12" --ks-pass env:QA_PASS --key-pass env:QA_PASS \
        --v4-signing-enabled false --out "$out/$name.apk" "$out/staged.apk"
}
make_apk 415 local valid ""
make_apk 415 foreign invalid ""
make_apk 414 local reject invalid.apk
make_apk 414 local accept valid.apk
rm "$out/local.p12" "$out/foreign.p12"
