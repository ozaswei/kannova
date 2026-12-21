#!/usr/bin/env python3
"""Independent name/size/byte comparison of unsigned edition vs exact 411.

Native APK signing block excluded via ZipFile; by design only identity manifest,
resource name field, app DEX and paired input source/version and the tested network listener may differ.
The x86-only QA input must match all universal edition entries except the
other 30 ABI library payloads.
"""
import argparse, hashlib, json, pathlib, zipfile
from patch_edition_manifest import patch as manifest
from patch_edition_resources import patch as resources
BASE_SHA='992317ba7596119ad435761dafef5449ae8262c40d5c7d2abae52f9775999ec4'
CHANGES={'AndroidManifest.xml','resources.arsc','classes3.dex','assets/kannova-extension/manifest.json','assets/kannova-extension/voice-source.js','assets/kannova-extension/background.js'}
def hashfile(path):
    with open(path,'rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
def datahash(data):return hashlib.sha256(data).hexdigest()
def inventory(z):
    assert len(z.namelist())==len(set(z.namelist()))
    return {n:(z.getinfo(n).file_size,z.getinfo(n).compress_type,datahash(z.read(n))) for n in z.namelist()}
def verify(previous,universal,x86,dex):
    assert hashfile(previous)==BASE_SHA,'unexpected build411 comparison artifact'
    dexbytes=dex.read_bytes() if dex else None
    with zipfile.ZipFile(previous) as old,zipfile.ZipFile(universal) as edition,zipfile.ZipFile(x86) as lab:
        a,b,c=inventory(old),inventory(edition),inventory(lab)
        assert a.keys()==b.keys()
        changes={n for n in a if a[n]!=b[n]}
        assert changes==CHANGES,changes
        assert edition.read('AndroidManifest.xml')==manifest(old.read('AndroidManifest.xml'))
        assert edition.read('resources.arsc')==resources(old.read('resources.arsc'))
        for fname in ('manifest.json','voice-source.js','background.js'):
            assert edition.read('assets/kannova-extension/'+fname)==(pathlib.Path(__file__).resolve().parents[2]/'assets'/'kannova-extension'/fname).read_bytes()
        if dexbytes is not None:assert edition.read('classes3.dex')==dexbytes
        assert not any(n.startswith('META-INF/') and n.upper().endswith(('.SF','.RSA','.EC','.DSA')) for n in b)
        dropped={n for n in b if n.startswith(('lib/arm64-v8a/','lib/armeabi-v7a/'))}
        assert len(dropped)==30 and set(c)==set(b)-dropped and all(c[n]==b[n] for n in c)
        assert len(b)==196 and len(c)==166
        report={
           'previous':str(previous),'previous_sha256':BASE_SHA,'edition':str(universal),'edition_sha256':hashfile(universal),
           'x86':str(x86),'x86_sha256':hashfile(x86),'universal_entries':len(b),'x86_entries':len(c),
           'changed':{n:{'old':a[n],'new':b[n]} for n in sorted(changes)},
           'unchanged_payload_count':len(b)-len(changes),'dropped_in_x86':sorted(dropped),
           'exact_manifest_identity_patch':True,'exact_resource_identity_patch':True,'x86_payload_subset_equal':True,
        }
    return report
if __name__=='__main__':
    p=argparse.ArgumentParser()
    for arg in ('previous','universal','x86'):p.add_argument('--'+arg,type=pathlib.Path,required=True)
    p.add_argument('--app-dex',type=pathlib.Path)
    p.add_argument('--report',type=pathlib.Path)
    a=p.parse_args();report=verify(a.previous,a.universal,a.x86,a.app_dex);s=json.dumps(report,indent=2)+'\n'
    if a.report:a.report.write_text(s)
    print(s)
