#!/usr/bin/env python3
"""Compile the Edition project using the dependencies restored by build_edition.sh."""
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

from verify_payloads import verify

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
ANDROID = ROOT / "android"
MANIFEST = ANDROID / "AndroidManifest.xml"
RUNTIME = json.loads((HERE / "android-lock.json").read_text())
EXTENSIONS = {name: data for name, data in json.loads((ROOT / "tools/extensions-lock.json").read_text()).items()
              if name.endswith(".xpi")}
ABIS = ("armeabi-v7a", "arm64-v8a", "x86_64")
NS = "{http://schemas.android.com/apk/res/android}"


def run(*args):
    subprocess.run(args, check=True)


def compile_android(tools, work, minimum):
    """Compile dependency bytecode and all Android resources with the SDK."""
    runtime = tools / "runtime"
    platform = tools / "android-36/android.jar"
    aapt = tools / "android-15/aapt2"
    jars = []
    overlays = []
    for name in sorted(RUNTIME):
        src = runtime / name
        if name in ("r8.jar", "android36.zip"):
            continue
        if src.suffix == ".jar":
            jars.append(src)
            continue
        if src.suffix != ".aar":
            raise ValueError(f"Unknown runtime input {name}")
        with ZipFile(src) as archive:
            dest = work / name
            dest.mkdir()
            if any(k.startswith("libs/") and k.endswith(".jar") for k in archive.namelist()):
                raise ValueError(f"Unexpected nested library in {name}")
            if "classes.jar" in archive.namelist():
                jars.append(Path(archive.extract("classes.jar", dest)))
            res = [k for k in archive.namelist() if k.startswith("res/") and not k.endswith("/")]
            if res:
                archive.extractall(dest, res)
                run(aapt, "compile", "--dir", dest / "res", "-o", dest / "res.zip")
                overlays.extend(["-R", dest / "res.zip"])

    run(aapt, "compile", "--dir", ANDROID / "res", "-o", work / "app.zip")
    run(aapt, "link", "--auto-add-overlay", "--stable-ids", ANDROID / "stable-ids.txt",
        "-I", platform, "--manifest", MANIFEST, "-o", work / "resources.zip",
        *overlays, "-R", work / "app.zip")

    dex = work / "dex"
    dex.mkdir()
    print(f"Compiling {len(jars)} runtime libraries with D8")
    run("java", "-Xmx1700m", "-XX:ActiveProcessorCount=4", "-cp", runtime / "r8.jar",
        "com.android.tools.r8.D8", "--release", "--min-api", minimum,
        "--lib", platform, "--output", dex, *jars)
    if sorted(p.name for p in dex.iterdir()) != ["classes.dex", "classes2.dex"]:
        raise ValueError("Unexpected runtime DEX layout. Check the Android dependency lock.")
    print("Assembling Kannova code")
    smali = json.loads((ROOT / "tools/toolchain-lock.json").read_text())
    cp = ":".join(str(tools / p) for p in sorted(smali) if p.startswith("smali/") and p.endswith(".jar"))
    run("java", "-cp", cp, "com.android.tools.smali.smali.Main", "assemble",
        "-a", minimum, ROOT / "smali-39", "-o", dex / "classes3.dex")
    compile_updates(tools, work, minimum)
    return jars


def compile_updates(tools, work, minimum):
    """Build the Java updater from this checkout. Keep runtime and app DEX independent."""
    classes, dex = work / "update-classes", work / "update-dex"
    classes.mkdir()
    dex.mkdir()
    platform = tools / "android-36/android.jar"
    sources = sorted((ANDROID / "java").rglob("*.java"))
    stubs = work / "compile-only"
    stubs.mkdir()
    compiler = ("java", "-jar", tools / "ecj.jar", "-8", "-proc:none", "-encoding", "UTF-8",
                "-bootclasspath", f"{platform}:{tools}/android-15/core-lambda-stubs.jar")
    # Keep declarations for the smali API separate. Only real implementations
    # from android/java are ever submitted to D8 as program classes.
    gecko = work / "geckoview.aar/classes.jar"
    run(*compiler, "-classpath", gecko, "-d", stubs, *sorted((ANDROID / "compile-only").rglob("*.java")))
    run(*compiler, "-classpath", f"{stubs}:{gecko}", "-d", classes, *sources)
    run("java", "-cp", tools / "runtime/r8.jar", "com.android.tools.r8.D8",
        "--release", "--min-api", minimum, "--lib", platform,
        "--classpath", stubs, "--classpath", gecko, "--output", dex, *sorted(classes.rglob("*.class")))
    if list(dex.glob("*.dex")) != [dex / "classes.dex"]:
        raise ValueError("Expected one DEX for the updater")
    shutil.move(str(dex / "classes.dex"), work / "dex/classes4.dex")


def write_apk(path, tools, work, jars, abis):
    hashes = {}

    def put(name, data, compression=ZIP_DEFLATED):
        if name in hashes or name.startswith("/") or ".." in Path(name).parts:
            raise ValueError(f"Invalid or repeated ZIP entry {name}")
        hashes[name] = hashlib.sha256(data).hexdigest()
        if name in EXTENSIONS and hashes[name] != EXTENSIONS[name]["sha256"]:
            raise ValueError(f"Extension does not match the lock file: {name}")
        # Fixed times keep local filesystem timestamps out of build products.
        out.writestr(ZipInfo(name, (1981, 1, 1, 0, 0, 0)), data, compress_type=compression,
                     compresslevel=6 if compression == ZIP_DEFLATED else None)

    with ZipFile(path, "w") as out:
        with ZipFile(work / "resources.zip") as res:
            for item in res.infolist():
                put(item.filename, res.read(item), item.compress_type)
        for dex in sorted((work / "dex").glob("*.dex")):
            put(dex.name, dex.read_bytes())
        # An explicit list prevents local files in the assets directory from leaking.
        for name in (ANDROID / "assets.txt").read_text().splitlines() + list(EXTENSIONS):
            asset = ROOT / name
            if not name.startswith("assets/") or ROOT / "assets" not in asset.resolve().parents:
                raise ValueError(f"Unsafe asset path {name}")
            put(name, asset.read_bytes())
        with ZipFile(tools / "runtime/geckoview.aar") as gecko:
            put("assets/omni.ja", gecko.read("assets/omni.ja"))
            for name in sorted(gecko.namelist()):
                if name.endswith(".so") and name.startswith(tuple(f"jni/{abi}/" for abi in abis)):
                    put("lib/" + name[4:], gecko.read(name))
        # Keep runtime service descriptors and data, excluding jar signing metadata.
        for jar in jars:
            with ZipFile(jar) as lib:
                for name in sorted(lib.namelist()):
                    if name.endswith("/") or name.startswith("META-INF/maven/"):
                        continue
                    if name.endswith((".kotlin_builtins", ".properties", ".version", ".bin",
                                      "LICENSE.txt")) or name.startswith("META-INF/services/"):
                        put(name, lib.read(name))
    return hashes


def package(tools, work, jars, manifest):
    version = manifest.get(NS + "versionCode")
    align = tools / "android-15/zipalign"
    outputs = []
    universal = None
    for suffix, abis in [("", ABIS), ("-x86", ("x86_64",))]:
        path = work / f"Kannova-{version}-edition{suffix}-unsigned-aligned.apk"
        raw = work / "unsigned.apk"
        print("Packaging", path.name)
        entries = write_apk(raw, tools, work, jars, abis)
        run(align, "-f", "-P", "16", "4", raw, path)
        run(align, "-c", "-P", "16", "4", path)
        raw.unlink()
        verify(tools, path, entries, abis, manifest, ANDROID, universal)
        if universal is None:
            universal = entries
        outputs.append(path)
    return outputs


def main(tools, output):
    manifest = ET.parse(MANIFEST).getroot()
    minimum = manifest.find("uses-sdk").attrib[NS + "minSdkVersion"]
    output.mkdir(parents=True, exist_ok=True)
    if not output.is_dir():
        raise ValueError("Output must be a directory")
    with tempfile.TemporaryDirectory(dir=output, prefix=".edition-") as tmp:
        work = Path(tmp)
        jars = compile_android(tools, work, minimum)
        for path in package(tools, work, jars, manifest):
            with path.open("rb") as stream:
                digest = hashlib.file_digest(stream, "sha256").hexdigest()
            target = path.replace(output / path.name)
            print(digest, target)


if __name__ == "__main__":
    main(*(Path(arg).resolve() for arg in sys.argv[1:]))
