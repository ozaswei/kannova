# Android updater tests

Use a throwaway Android 8+ emulator and a Linux checkout with the [build tools](../../tools/edition/BUILD-EDITION.md), `zip`, OpenSSL and `adb`. These tests use a separate package, `com.kannova.qa414`. The release data and tiny APKs are local. No public release or Edition signing key is needed.

Build first with `./build.sh`. Run the following from the repository root with one emulator connected. Use an unused output path. The script extracts the production updater DEX and adds the test activity in a separate DEX. Keep these files outside the repository.

```bash
out="$(mktemp -d)/fixtures"
bash tests/updates/build-fixtures.sh build/Kannova-419-edition-unsigned-aligned.apk "$out"
adb push "$out/tests-all.jar" /data/local/tmp/tests.jar
adb shell 'CLASSPATH=/data/local/tmp/tests.jar app_process /system/bin com.kannova.app.updates.ReleaseTest'
adb install -r "$out/reject.apk"
adb shell am start -n com.kannova.qa414/com.kannova.app.updates.Harness
```

1. Expect 21 checks for metadata, permitted hosts, byte counts and SHA-256. The screen should show installed fixture 414, available 415 and a clear Auto-update checkbox.
2. Choose **Update**. If prompted, allow installs for the test fixture in Android settings and return. The app should reject the mismatched signing certificate and stay on build 414.
3. Install the second 414 fixture with `adb install -r "$out/accept.apk"`. Relaunch the same activity. Choose **Update** and approve Android’s installer if prompted. Check `adb shell dumpsys package com.kannova.qa414 | grep versionCode`. Expect 415. Reopen the fixture to check the no-release state.
4. To test automatic mode, remove only the test package with `adb uninstall com.kannova.qa414` and reinstall the accept fixture. Allow installation from that source in Settings. On an unmetered connection, enable **Auto-update**. Expect an install request. On a metered or offline device, verify that auto-update waits and manual update remains available.

The fixture replaces HTTPS responses only inside its own process. It cannot establish live GitHub connectivity, manufacturer-specific installer behavior or performance on a physical TV.


For the 419 modal checks, grant install permission to the disposable fixture, then start the harness with the test flag.

```bash
adb shell am start -S -n com.kannova.qa414/com.kannova.app.updates.Harness --ez exercise true
adb logcat -d -s Update419
```

The harness presses Update when available and checks the immediate lock, percentage, Back, D-pad, gamepad A, Enter, spinner and retry state. Reject the first valid installation in Android, repeat the command and approve the second one. Verify the installed build with the package manager. The test uses a paced local download. The harness and fixture identities are never part of the app.
