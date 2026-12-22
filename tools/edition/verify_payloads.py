"""Check the aligned APK directly against project inputs and compiler outputs."""
import hashlib
import re
import subprocess
from zipfile import ZipFile, ZIP_STORED


def verify(tools, apk, entries, abis, manifest, android, universal):
    ns = "{http://schemas.android.com/apk/res/android}"
    sdk = tools / "android-15"
    identity = subprocess.check_output([sdk / "aapt", "dump", "badging", apk], text=True)
    expected = (f"package: name='{manifest.get('package')}' "
                f"versionCode='{manifest.get(ns + 'versionCode')}' "
                f"versionName='{manifest.get(ns + 'versionName')}'")
    if not identity.startswith(expected) or "leanback-launchable-activity:" not in identity:
        raise ValueError("Wrong Edition identity or missing Android TV entry point")
    resources = subprocess.check_output([sdk / "aapt2", "dump", "resources", apk], text=True)
    actual = set(re.findall(r"resource (0x7f[0-9a-f]{6}) ([^ ]+/\S+)", resources))
    stable = set()
    for line in (android / "stable-ids.txt").read_text().splitlines():
        tag, code = line.split(" = ")
        stable.add((code, tag.split(":", 1)[1]))
    if actual != stable:
        raise ValueError(f"Resource ID mismatch: {sorted(stable ^ actual)[:5]}")

    required = {"assets/omni.ja", "AndroidManifest.xml", "resources.arsc",
                "classes.dex", "classes2.dex", "classes3.dex", "classes4.dex"}
    required.update(f"lib/{abi}/libxul.so" for abi in abis)
    if not required.issubset(entries):
        raise ValueError(f"Missing APK components: {required - entries.keys()}")
    if universal is not None:
        subset = {k: v for k, v in universal.items()
                  if not k.startswith("lib/") or k.split("/")[1] in abis}
        if subset != entries:
            raise ValueError("Emulator build differs beyond the selected native libraries")
    with ZipFile(apk) as z:
        if set(z.namelist()) != entries.keys() or len(z.infolist()) != len(entries):
            raise ValueError("Unexpected APK contents")
        if z.getinfo("resources.arsc").compress_type != ZIP_STORED:
            raise ValueError("resources.arsc must be uncompressed")
        for name, digest in entries.items():
            with z.open(name) as f:
                if hashlib.file_digest(f, "sha256").hexdigest() != digest:
                    raise ValueError(f"Payload verification failed: {name}")
    print(f"Verified {len(entries)} entries and {len(stable)} resource IDs for {', '.join(abis)}")
