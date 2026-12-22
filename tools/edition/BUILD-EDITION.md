# Build Kannova 4.0 Edition

The Android package is `com.kannova.app.edition`, version 4.0a, build 415. Internal classes use the `com.kannova.app` namespace. One universal APK serves Android TV, tablets and phones running Android 8.0 or newer on the supported ABIs.

## Build a fresh checkout

Use a Linux x86_64 machine with Git, Bash, OpenJDK 21, Python 3.11 or newer, unzip and trusted CA certificates. On Windows, run these commands inside Ubuntu 24.04 on WSL2, in your Linux home directory. Allow about 3 GB of free disk space and 4 GB of RAM.

```bash
# On Ubuntu 24.04, install these once if needed
sudo apt-get update
sudo apt-get install git openjdk-21-jdk-headless python3 unzip ca-certificates
git clone https://github.com/ozaswei/kannova.git
cd kannova
./build.sh
```

The script accepts an optional output directory, for example `./build.sh out`. If you used GitHub's Download ZIP, unpack it and run `bash build.sh` in the extracted repository root. No Git history is required.

| Output in the default build directory | Use |
| --- | --- |
| `build/Kannova-415-edition-unsigned-aligned.apk` | ARMv7, ARM64 and x86_64 devices |
| `build/Kannova-415-edition-x86-unsigned-aligned.apk` | x86_64 Android emulators only |

Both outputs are unsigned and aligned. Sign before installing. A successful run prints SHA-256 digests of both local files.

## What the build compiles

An older packaging script copied the manifest, compiled resources, browser runtime and library bytecode from build 392. The current build creates each part independently. No Kannova APK, precompiled app DEX, old signature or comparison build is an input.

1. [Bootstrap](../bootstrap-toolchain.py) retrieves the [SDK and smali tools](../toolchain-lock.json) and [Android platform, D8 and runtime libraries](android-lock.json). The [extension fetcher](../fetch-extensions.py) restores the two signed XPIs from the [extension lock](../extensions-lock.json). Each file must match its recorded SHA-256 digest.
2. AAPT2 compiles library resources and [app resources](../../android/res/) and links the [manifest](../../android/AndroidManifest.xml) against API 36. The manifest sets minimum API 26 and target API 34. The [stable ID map](../../android/stable-ids.txt) keeps resources consistent with the reconstructed application's R classes.
3. D8 compiles the locked JARs and AAR class files, including GeckoView, AndroidX, Media3 and Kotlin. Smali assembles [the app](../../smali-39/) into its own DEX. ECJ and D8 compile the [updater and Android controls](../../android/java/com/kannova/app/) to `classes4.dex` from source. The [compile-only declarations](../../android/compile-only/) describe classes supplied by the smali DEX and are excluded from the package. Java files under [helpers](../../helpers/) support maintenance and tests. Rebuild the corresponding smali after changing a helper.
4. The [packager](package_edition.py) takes native libraries and `omni.ja` directly from Mozilla's pinned GeckoView AAR. It adds the signed XPIs, [listed app assets](../../android/assets.txt) and Java runtime data. Add new app assets to that list explicitly.
5. The build runs zipalign and [checks](verify_payloads.py) the resulting app ID and version, TV launcher, stable resources, required native libraries and every aligned entry's digest. The emulator build must match the universal package apart from the ARM libraries.

Dependency updates require deliberate lock-file updates. Review resource ID and DEX layout changes before accepting a new library version. The previous APK's file hash will differ because dependency DEX, resource paths and ZIP metadata are regenerated.

## Cache and offline builds

The first run requires HTTPS access to the pinned Google, Maven, Mozilla and Mozilla Add-ons hosts. The default tool cache is `.k39a-tools/`. Change the location with `KANNOVA_TOOLS`. An existing cache is verified again on each run. If a checksum check fails, investigate the named file and fetch a clean copy from its listed source.

```bash
export KANNOVA_TOOLS="$HOME/.cache/kannova-tools"
python3 tools/bootstrap-toolchain.py --android "$KANNOVA_TOOLS"
python3 tools/fetch-extensions.py
./build.sh
```

To build offline, retain the full tool cache and the two verified XPI files under `assets/upstream-extensions/`. To restore extensions from an external folder, run `python3 tools/fetch-extensions.py --cache /path/to/cache` using the filenames from the lock. Add `--sources` to fetch the inspection archives for the [ad-protection tests](../../AD-PROTECTION.md#running-the-checks). The test archives are excluded from the APK.

## Sign and install

Keep keystores and recovery material outside the repository. To update an installed Edition, use its original signing key. For a new release increment `android:versionCode` in the manifest and adjust the output name below. An independently signed build belongs on a clean test device or emulator. Removing a previous installation can erase local data.

For a local test, create a disposable key once with the JDK. Allow the tools to prompt for passwords. Use a new key path if the file already exists.

```bash
mkdir -p "$HOME/.local/share/kannova"
KEY="$HOME/.local/share/kannova/test.p12"
keytool -genkeypair -keystore "$KEY" -storetype PKCS12 -alias test \
  -keyalg RSA -keysize 3072 -validity 365 -dname "CN=Kannova Local Test"
```

From the repository root, sign a copy and check it before installing. Set `KEY` to your existing keystore path if signing with an existing identity. The last two commands require Android platform-tools and a connected test device or emulator.

```bash
SDK="${KANNOVA_TOOLS:-$PWD/.k39a-tools}/android-15"
"$SDK/apksigner" sign --ks "$KEY" --out build/Kannova-test.apk \
  build/Kannova-415-edition-unsigned-aligned.apk
"$SDK/apksigner" verify --verbose build/Kannova-test.apk
adb install -r build/Kannova-test.apk
adb shell am start -W -n com.kannova.app.edition/com.kannova.app.MainActivity
```

Before redistributing a build, review the [upstream revisions](../../upstream-source/SOURCE-MANIFEST.md), [extension notices](../../assets/upstream-extensions/NOTICE.md) and the licences of the runtime dependencies.

## Publish an Edition update

Publish each major Edition build intended for device testing. This is a public distribution channel for every Edition installation that checks for updates. Keep routine commits and experimental builds off the channel.

1. Increase the version code and update the version name in the Android manifest. Build and test the universal APK and sign it privately with the existing Edition key. Keep the package name unchanged. Keep the keystore, passwords and recovery files outside Git and GitHub.
2. Run the following from the repository root. Keep the matching unsigned universal build in `build/`. Supply the signed APK outside Git and short release notes suitable for the app.

```bash
python3 tools/edition/release.py --prepare /absolute/path/to/tested-edition.apk \
  --notes 'Summarize what to test in this build.'
python3 tools/edition/release.py
git add release/edition.json release/edition.sig.b64
```

3. Review and push the two generated files to `main` with the matching source. The JSON records the version, checksum and notes. The second file contains public ZIP headers, signature metadata and the directory from the tested APK. It cannot sign another build. Never include signing credentials.
4. Check [Publish tested Edition update](https://github.com/ozaswei/kannova/actions/workflows/edition-release.yml). A change to `release/edition.json` on `main` triggers a clean build. A read-only job reproduces the tested APK using its public signature data and verifies the complete SHA-256, certificate, package, version, architectures and alignment. A separate publication job checks the uploaded draft before marking it latest. An existing equal or newer public build is left alone. A failed comparison stops publication. Use the manual workflow trigger on the same source after a transient failure.
5. Verify [the latest release](https://github.com/ozaswei/kannova/releases/latest) has `Kannova-<decimal version code>-edition.apk` and the expected checksum. Drafts, prereleases, unsigned builds and architecture-specific file names are ignored by the app. The separate Build Android APK workflow still produces unsigned artifacts only.

The client sends an unauthenticated HTTPS request to GitHub. It accepts only repository asset links and HTTPS redirects to approved GitHub hosts, caps downloads at 768 MiB and uses private cache storage. It compares the installed and incoming certificates and asks Android’s package installer to handle the final installation. On a metered connection, the user can still choose a manual update. A third-party build signed with a different key will reject official updates.

For the local verification procedure see [the Android updater tests](../../tests/updates/README.md).
