#!/usr/bin/env python3
"""Restore the upstream signed extensions for the Edition build. No signing keys needed."""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import tempfile
import urllib.request

ROOT = Path(__file__).resolve().parents[1]
LOCK = Path(__file__).with_name("extensions-lock.json")


def verify(path, record):
    if path.stat().st_size != record["bytes"]:
        raise ValueError(f"unexpected size for {path.name}")
    with path.open("rb") as stream:
        if hashlib.file_digest(stream, "sha256").hexdigest() != record["sha256"]:
            raise ValueError(f"unexpected digest for {path.name}")


def restore(rel, record, cache):
    target = ROOT / rel
    if target.is_symlink() or ROOT not in target.resolve().parents:
        raise ValueError(f"unsafe path {rel}")
    if target.exists():
        verify(target, record)
        print("Verified", rel)
        return
    target.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=target.parent) as td:
        tmp = Path(td) / target.name
        if cache is not None:
            shutil.copyfile(cache / target.name, tmp)
        else:
            if not record["url"].startswith(("https://addons.mozilla.org/", "https://codeload.github.com/")):
                raise ValueError(f"unexpected source for {rel}")
            with urllib.request.urlopen(record["url"], timeout=90) as response:
                if not response.geturl().startswith("https://"):
                    raise ValueError("insecure redirect")
                with tmp.open("wb") as out:
                    out.write(response.read(record["bytes"] + 1))
        verify(tmp, record)
        tmp.replace(target)
        print("Restored and verified", rel)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sources", action="store_true",
                        help="also fetch pinned upstream source archives for inspection and tests")
    parser.add_argument("--cache", type=Path, help="offline directory containing the files by basename")
    args = parser.parse_args()
    for rel, record in json.loads(LOCK.read_text()).items():
        if args.sources or rel.endswith(".xpi"):
            try:
                restore(rel, record, args.cache)
            except (OSError, ValueError) as exc:
                raise SystemExit(f"{rel}: {exc}. Check the lock file and use a matching verified copy.") from exc


if __name__ == "__main__":
    main()
