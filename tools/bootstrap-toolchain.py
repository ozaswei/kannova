#!/usr/bin/env python3
"""Download exact official SDK and Maven artifacts used by Kannova 4.0 Edition.
Requires Python 3.11+, OpenJDK 21 JRE, unzip, network to Google repositories.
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
parser.add_argument("destination", help="Local folder, e.g. .k39a-tools")
args = parser.parse_args()
root = Path(args.destination).resolve()
root.mkdir(parents=True, exist_ok=True)
lock = json.loads(Path(__file__).with_name("toolchain-lock.json").read_text())

def download(pair):
    relative, metadata = pair
    path = root / relative
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists() and hashlib.file_digest(path.open("rb"), "sha256").hexdigest() == metadata["sha256"]:
        print("Verified existing", relative)
        return
    part = path.with_suffix(path.suffix + ".part")
    h = hashlib.sha256()
    url = metadata["url"]
    fallback = url.replace("https://maven-central.storage-download.googleapis.com", "https://repo1.maven.org")
    for attempt in dict.fromkeys((url, fallback, url)):
        try:
            h = hashlib.sha256()
            with urllib.request.urlopen(attempt, timeout=90) as stream, part.open("wb") as dst:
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

for cmd in (["java", "-cp", str(root / "smali" / "*"), "com.android.tools.smali.baksmali.Main", "--version"],
            ["java", "-cp", str(root / "smali" / "*"), "com.android.tools.smali.smali.Main", "--version"],
            [str(root / "android-15" / "apksigner"), "version"]):
    subprocess.run(cmd, check=True)
print("Toolchain ready:", root)
