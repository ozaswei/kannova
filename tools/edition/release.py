#!/usr/bin/env python3
"""Reproduce an already signed Edition release without giving CI a signing key.

The public receipt contains ZIP framing and the signature metadata from the tested
APK. Each application payload must come from a fresh source build. A different
payload, signer, version or final byte digest prevents publication.
"""
import argparse
import base64
import hashlib
import json
import os
from pathlib import Path
import re
import struct
import subprocess
import tempfile
import xml.etree.ElementTree as ET
import zipfile
import zlib

ROOT = Path(__file__).resolve().parents[2]
SDK = Path(os.environ.get("KANNOVA_TOOLS", ROOT / ".k39a-tools")) / "android-15"
CERT = "e20e38c3cbeac9e76e6b53b896a1c641e34c10c74ff9049c30e59a853f9ad01e"
APP = "com.kannova.app.edition"
NS = "{http://schemas.android.com/apk/res/android}"
RECEIPT = ROOT / "release/edition.json"
FRAMING = ROOT / "release/edition.sig.b64"
MAX_FRAME = 512 * 1024


def require(ok, message):
    if not ok:
        raise ValueError(message)


def identity():
    manifest = ET.parse(ROOT / "android/AndroidManifest.xml").getroot()
    code = manifest.attrib[NS + "versionCode"]
    name = manifest.attrib[NS + "versionName"]
    require(manifest.attrib["package"] == APP and re.fullmatch(r"[1-9][0-9]{0,9}", code)
            and re.fullmatch(r"[0-9][A-Za-z0-9._+-]{0,60}", name), "Invalid Edition version")
    return code, name


def verify(path, code, name):
    certificate = subprocess.check_output(
        [SDK / "apksigner", "verify", "--verbose", "--print-certs", path], text=True)
    require(re.findall(r"Signer #\d+ certificate SHA-256 digest: (\w+)", certificate) == [CERT]
            and "Verified using v2 scheme (APK Signature Scheme v2): true" in certificate,
            "Not a signed Kannova Edition release")
    info = subprocess.check_output([SDK / "aapt", "dump", "badging", path], text=True)
    require(info.startswith(f"package: name='{APP}' versionCode='{code}' versionName='{name}' ")
            and "leanback-launchable-activity:" in info, "Incorrect package or version")
    subprocess.run([SDK / "zipalign", "-c", "-P", "16", "4", path], check=True)
    with zipfile.ZipFile(path) as archive:
        for abi in ("armeabi-v7a", "arm64-v8a", "x86_64"):
            archive.getinfo(f"lib/{abi}/libxul.so")


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def payloads(path):
    """Yield each raw ZIP payload and its preceding header, excluding JAR signatures."""
    with zipfile.ZipFile(path) as archive, path.open("rb") as stream:
        pos = 0
        for entry in sorted(archive.infolist(), key=lambda item: item.header_offset):
            if re.fullmatch(r"META-INF/(MANIFEST\.MF|[^/]+\.(SF|RSA|EC|DSA))", entry.filename):
                break
            stream.seek(entry.header_offset + 26)
            n, extra = struct.unpack("<HH", stream.read(4))
            size = entry.header_offset + 30 + n + extra - pos
            require(30 <= size <= MAX_FRAME, "Unexpected ZIP framing")
            stream.seek(pos)
            header = stream.read(size)
            data = stream.read(entry.compress_size)
            require(len(data) == entry.compress_size, "Truncated payload")
            yield entry.filename, header, data
            pos = stream.tell()
        tail = stream.read(MAX_FRAME + 1)
        require(len(tail) <= MAX_FRAME, "Unexpected ZIP trailer")
        yield None, tail, b""


def restore(unsigned, target, receipt, frame):
    code, name = identity()
    require(receipt["code"] == int(code) and receipt["version"] == name, "Stale receipt")
    require(len(frame) <= MAX_FRAME, "Oversized ZIP metadata")
    target.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=target.parent) as folder:
        candidate = Path(folder) / "check.apk"
        with candidate.open("wb") as out:
            offset = 0
            for filename, _, data in payloads(unsigned):
                size, = struct.unpack_from("<I", frame, offset)
                offset += 4
                out.write(frame[offset:offset+size])
                offset += size
                out.write(data)
            require(offset == len(frame), "Wrong ZIP layout")
        require(digest(candidate) == receipt["sha256"], "Rebuild differs from the tested APK")
        verify(candidate, code, name)
        candidate.replace(target)
    print("Verified", receipt["sha256"], target)


def prepare(signed, unsigned, notes):
    code, name = identity()
    verify(signed, code, name)
    require(0 < len(notes) <= 500, "Supply 1–500 characters of notes")
    frame = bytearray()
    for (filename, header, data), (rebuilt, _, copy) in zip(payloads(signed), payloads(unsigned), strict=True):
        require(filename == rebuilt and data == copy, f"Build mismatch at {filename}")
        frame.extend(struct.pack("<I", len(header)))
        frame.extend(header)
    receipt = dict(code=int(code), version=name, sha256=digest(signed), notes=notes)
    with tempfile.TemporaryDirectory() as tmp:
        restore(unsigned, Path(tmp) / "verified.apk", receipt, frame)
    RECEIPT.parent.mkdir(exist_ok=True)
    FRAMING.write_bytes(base64.encodebytes(zlib.compress(frame, 9)))
    RECEIPT.write_text(json.dumps(receipt, indent=2, ensure_ascii=False) + "\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--prepare", type=Path, metavar="TESTED_SIGNED_APK")
    parser.add_argument("--notes")
    parser.add_argument("--build", type=Path, default=ROOT / "build")
    args = parser.parse_args()
    code, name = identity()
    unsigned = args.build / f"Kannova-{code}-edition-unsigned-aligned.apk"
    if args.prepare:
        prepare(args.prepare, unsigned, (args.notes or "").strip())
        return
    receipt = json.loads(RECEIPT.read_text())
    dec = zlib.decompressobj()
    frame = dec.decompress(base64.b64decode(FRAMING.read_bytes()), MAX_FRAME + 1)
    require(dec.eof and not dec.unused_data, "Invalid release framing")
    target = args.build / f"Kannova-{code}-edition.apk"
    restore(unsigned, target, receipt, frame)
    (args.build / "release-notes.txt").write_text(receipt["notes"] + "\n")
    if os.environ.get("GITHUB_OUTPUT"):
        with open(os.environ["GITHUB_OUTPUT"], "a") as out:
            out.write(f"code={code}\nname={name}\nsha256={receipt['sha256']}\n")


if __name__ == "__main__":
    main()
