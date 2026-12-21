#!/usr/bin/env python3
"""Reconstruct edition build 413 from the pinned original 392 APK and source.

No dependence on an intermediate installed APK. The original 392-to-411
manifest fixer is reused in memory, then the 413 app identity changes only
the qualified manifest and resource package fields. Reassemble app DEX from
source with the new scheme. Preserve protected DEX, Gecko, all assets and
resource values. No signing keys or test CA files are used.
"""
from __future__ import annotations
import argparse, hashlib, pathlib, sys, zipfile
HERE=pathlib.Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
import package_update as baseline
from patch_edition_manifest import patch as edition_manifest
from patch_edition_resources import patch as edition_resources
ABIS={'arm64-v8a','armeabi-v7a','x86_64'}
def digest(data):return hashlib.sha256(data).hexdigest()
def build(base,dex,assets,output,x86):
    assert baseline.file_hash(base)==baseline.BASE_SHA,'wrong pinned signed build 392 template'
    assert baseline.VERSION_CODE==411 and baseline.VERSION_NAME=='4.0'
    new=dex.read_bytes(); assert new.startswith(b'dex\n')
    assert b'kannova-edition://pair#' in new and b'kannova://pair#' not in new
    changed=[];removed=[]
    provided={'assets/'+p.relative_to(assets).as_posix():p for p in assets.rglob('*') if p.is_file()}
    assert all(n.startswith('assets/') and '..' not in pathlib.Path(n).parts for n in provided)
    with zipfile.ZipFile(base) as src,zipfile.ZipFile(output,'w',allowZip64=False,compression=zipfile.ZIP_DEFLATED,compresslevel=6) as out:
        assert len(src.namelist())==len(set(src.namelist()))
        for original in src.infolist():
            name=original.filename
            if baseline.is_legacy_signature(name):continue
            if x86 and name.startswith('lib/') and name.split('/')[1] != 'x86_64':
                removed.append(name);continue
            old=src.read(name);payload=old
            if name==baseline.APP_DEX:payload=new
            elif name==baseline.MANIFEST:
                mid=baseline.patch_manifest(old)
                assert digest(mid)=='b7b06dc35308940260ee9ec7b53709c1de208752db472f1af90a714d4bbf2c8d','intermediate manifest mismatch vs verified build 411'
                payload=edition_manifest(mid)
            elif name=='resources.arsc':payload=edition_resources(old)
            elif name in provided:payload=provided[name].read_bytes()
            if payload!=old:changed.append(name)
            out.writestr(baseline.aligned_info(out,original),payload)
        for name in sorted(set(provided)-set(src.namelist())):
            info=zipfile.ZipInfo(name);info.compress_type=zipfile.ZIP_DEFLATED
            out.writestr(info,provided[name].read_bytes());changed.append(name)
        assert all(n in changed for n in (baseline.APP_DEX,baseline.MANIFEST,'resources.arsc'))
        assert (len(removed)==30 if x86 else not removed),removed
        actual_abis={n.split('/')[1] for n in out.namelist() if n.startswith('lib/')}
        assert actual_abis==({'x86_64'} if x86 else ABIS),actual_abis
    print('Expected build 392 -> 413 patched/added payloads:',', '.join(changed))
    print('ABI qualification:',sorted(actual_abis))
    print('Unsigned APK:',output,output.stat().st_size,'bytes')
if __name__=='__main__':
    p=argparse.ArgumentParser()
    for arg in ('base','app-dex','assets','output'):p.add_argument('--'+arg,type=pathlib.Path,required=True)
    p.add_argument('--x86',action='store_true')
    a=p.parse_args();build(a.base,a.app_dex,a.assets,a.output,a.x86)
