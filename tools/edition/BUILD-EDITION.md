# Build Kannova 4.0 Edition

The package name is `com.kannova.app.edition`, the displayed version is 4.0 and the version code is 413. Internal classes still use the `com.kannova.app` namespace. The source includes the network-filter handoff and popup changes. The version code is unchanged to make comparison with the earlier 413 snapshot possible.

## Inputs

- Linux x86_64, Bash, OpenJDK 21, Python 3.11 or newer, unzip, GNU coreutils and the pinned [toolchain](../toolchain-lock.json). Use a normal Python interpreter with assertions enabled. The verification scripts rely on them.
- The original **Kannova 3.9a universal build 392 APK**, SHA-256 `718cada358f1048eeb08a046e1b463ac8ee58a53d0e730c97296596797fced99`. Supply your own verified copy outside the checkout. It provides original Android resources, GeckoView native libraries and unchanged DEX payloads. A fresh clone alone cannot produce the app without it. No previous signing key is needed to assemble this source.
- Original extension packages at the [pinned versions](../extensions-lock.json). The build restores missing files automatically and checks size and SHA-256. The original Mozilla signatures remain intact.
- For the optional test suite, install Node.js, OpenSSL and GNU tar. The tested Node version was 24. See [running the checks](../../AD-PROTECTION.md#running-the-checks).

## Build from a clean checkout

Run from the repository root. Keep the output directory outside the assets folder.

```bash
python3 tools/bootstrap-toolchain.py .k39a-tools
export SMALI_CP="$PWD/.k39a-tools/smali/*"
export ANDROID_BUILD_TOOLS="$PWD/.k39a-tools/android-15"
bash tools/edition/build_edition.sh /path/to/Kannova-3.9a-update392-universal.apk build
```

The toolchain bootstrap downloads pinned SDK and Maven inputs, checks their hashes and unpacks them. The Android build assembles `smali-39/` with smali 3.0.10. It rebuilds the intermediate manifest in memory, applies the Edition identity and resource changes, replaces the application DEX and packages the assets. Java in `helpers/` is supporting source. If you change a helper, also rebuild its matching smali and review the diff. The original migration scripts describe historical steps and are not part of an ordinary build.

### Offline or cached extensions

If you already have the upstream files, place them in a directory outside the checkout using the **basenames of the lock file paths**. For example, use `ublock-origin-1.77.4.xpi`. To copy and verify both XPIs, run the first command. The second command also restores the seven corresponding source archives used for inspections and tests.

```bash
python3 tools/fetch-extensions.py --cache /path/to/cache
python3 tools/fetch-extensions.py --sources --cache /path/to/cache
```

Omit `--cache` to use the official downloads. For an offline build, also supply the previously verified toolchain. An existing file with a mismatched hash stops the build. Quarantine the local copy and restore the pinned file. Never bypass verification. See the [source revisions](../../upstream-source/SOURCE-MANIFEST.md) and [extension notices](../../assets/upstream-extensions/NOTICE.md) before redistributing a build.

### Outputs

| File in the output directory | Use |
| --- | --- |
| `Kannova-413-edition-unsigned-aligned.apk` | Universal ARM64, ARMv7 and x86_64 package |
| `Kannova-413-edition-x86-unsigned-aligned.apk` | x86_64 emulator package with the 30 ARM library entries removed |
| `universal.identity.txt`, `x86.identity.txt` | Checked manifest identities |
| `edition-payload-comparison.json` | Optional comparison with the historical reference |

Both packages are **unsigned**, with 16 KiB alignment for stored native libraries. The reference unsigned SHA-256 digests from the tested ad-protection build are below. Changing inputs, compression libraries or build tools may change the digests.

```text
c1ae5f5d8c5475cfc94c642e302e15f4d2e8b8b7bfd30cc6282367771cfeff99  Kannova-413-edition-unsigned-aligned.apk
d6ed9256634d112726087fcbea62dbaa148cf12376c587786b4b38ef3a56fd3d  Kannova-413-edition-x86-unsigned-aligned.apk
```

For a payload audit, supply the path of the exact historical build 411 QA APK as a third argument to the build script. Its SHA-256 is `992317ba7596119ad435761dafef5449ae8262c40d5c7d2abae52f9775999ec4`. The verifier checks the manifest, resources, DEX and changed extension assets, the untouched payloads, and the emulator subset. This APK is only a comparison input.

## Signing and installation

The build does not sign or install anything. Use an isolated emulator for a test signed with your own disposable key. A published update requires the correct Edition signing identity and a new version code. Keep keystores, recovery data and passwords outside source control and supply credentials through secure prompts or a secret manager. Do not pass passwords on the command line.

An original-package installation is separate. Pair the phone again after moving to the Edition. A different signing key cannot replace a previously installed Edition in place. Uninstalling may erase local data.
