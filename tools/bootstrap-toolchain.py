#!/usr/bin/env python3
"""Download exact official SDK and Maven artifacts used by Kannova 4.0 Edition.
Requires Python 3.11+, OpenJDK 21 JRE, unzip, network to the locked HTTPS hosts.
Host-targeted for Linux x86_64. No signing material included.
"""
import argparse
import concurrent.futures
import hashlib
import json
from pathlib import Path
import subprocess
import urllib.request

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--android", action="store_true", help="Also restore the pinned runtime and Android 36 compile platform.")
parser.add_argument("destination", help="Local folder, e.g. .k39a-tools")
args = parser.parse_args()
root = Path(args.destination).resolve()
root.mkdir(parents=True, exist_ok=True)
lock = json.loads(Path(__file__).with_name("toolchain-lock.json").read_text())

if args.android:
    android = json.loads((Path(__file__).resolve().parent / "edition/android-lock.json").read_text())
    lock.update({"runtime/" + name: entry for name, entry in android.items()})

def download(pair):
    relative, metadata = pair
    path = root / relative
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.is_symlink() or root not in path.resolve().parents:
        raise ValueError("Unsafe dependency path: " + relative)
    if path.exists():
        with path.open("rb") as f:
            if hashlib.file_digest(f, "sha256").hexdigest() != metadata["sha256"]:
                raise ValueError(f"Checksum mismatch. Remove the damaged file and retry: {path}")
        print("Verified existing", relative)
        return
    part = path.with_suffix(path.suffix + ".part")
    if part.is_symlink():
        raise ValueError("Unsafe temporary path: " + relative)
    url = metadata["url"]
    if not url.startswith("https://"):
        raise ValueError("Insecure dependency URL for " + relative)
    fallback = url.replace("https://maven-central.storage-download.googleapis.com", "https://repo1.maven.org")
    for attempt in (url, fallback, url):
        try:
            h = hashlib.sha256()
            with urllib.request.urlopen(attempt, timeout=180) as stream, part.open("wb") as dst:
                if not stream.geturl().startswith("https://"):
                    raise ValueError("Insecure redirect for " + relative)
                while True:
                    chunk = stream.read(1024 * 1024)
                    if not chunk:
                        break
                    dst.write(chunk)
                    h.update(chunk)
            if h.hexdigest() != metadata["sha256"]:
                raise ValueError("SHA-256 mismatch: " + relative)
            part.replace(path)
            print("Verified download", relative)
            return
        except Exception as exc:
            print("Download failed", relative, type(exc).__name__)
            part.unlink(missing_ok=True)
    raise RuntimeError("Cannot obtain verified artifact " + relative)

with concurrent.futures.ThreadPoolExecutor(max_workers=6) as pool:
    list(pool.map(download, lock.items()))

for archive in ("build-tools.zip", "platform35.zip"):
    subprocess.run(["unzip", "-q", "-o", str(root / archive), "-d", str(root)], check=True)

if args.android:
    subprocess.run(["unzip", "-q", "-o", str(root / "runtime/android36.zip"),
                    "android-36/android.jar", "-d", str(root)], check=True)

smali_cp = ":".join(str(root / p) for p in sorted(lock) if p.startswith("smali/") and p.endswith(".jar"))
for cmd in (["java", "-cp", smali_cp, "com.android.tools.smali.baksmali.Main", "--version"],
            ["java", "-cp", smali_cp, "com.android.tools.smali.smali.Main", "--version"],
            [str(root / "android-15" / "apksigner"), "version"]):
    subprocess.run(cmd, check=True)
print("Toolchain ready:", root)
