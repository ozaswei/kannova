#!/usr/bin/env python3
"""Reconstruct 4.0 candidate (411) from the pinned signed 3.9a (392) baseline, preserving resources and native ABIs."""
from __future__ import annotations
import argparse, copy, hashlib, struct, zipfile
from pathlib import Path

BASE_SHA='718cada358f1048eeb08a046e1b463ac8ee58a53d0e730c97296596797fced99'
BASE_CODE=392
BASE_NAME='3.9a'
VERSION_CODE=411
VERSION_NAME='4.0'
APP_DEX='classes3.dex'
MANIFEST='AndroidManifest.xml'
PERMISSIONS=('android.permission.FOREGROUND_SERVICE','android.permission.FOREGROUND_SERVICE_CONNECTED_DEVICE','android.permission.CHANGE_NETWORK_STATE','android.permission.POST_NOTIFICATIONS')
SERVICE='com.kannova.app.AirRemoteService'
NO_INDEX=0xffffffff

def file_hash(path):
    with open(path,'rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()

def is_legacy_signature(name):
    upper=name.upper()
    return upper=='META-INF/MANIFEST.MF' or (upper.startswith('META-INF/') and upper.endswith(('.SF','.RSA','.DSA','.EC')))

def chunks(data):
    assert struct.unpack_from('<HHI',data)==(3,8,len(data))
    off=8
    while off<len(data):
        t,h,s=struct.unpack_from('<HHI',data,off)
        assert s>=h>=8 and off+s<=len(data)
        yield t,h,data[off:off+s]
        off+=s
    assert off==len(data)

def pool_strings(chunk):
    count,styles,flags,start,style_start=struct.unpack_from('<IIIII',chunk,8)
    assert styles==flags==style_start==0 and start==28+count*4
    strings=[]
    for i in range(count):
        q=start+struct.unpack_from('<I',chunk,28+i*4)[0]
        n=struct.unpack_from('<H',chunk,q)[0];q+=2
        if n&32768:
            n=((n&32767)<<16)|struct.unpack_from('<H',chunk,q)[0];q+=2
        end=q+n*2
        assert chunk[end:end+2]==b'\0\0'
        strings.append(chunk[q:end].decode('utf-16-le'))
    return strings

def make_pool(strings):
    offsets=[]; payload=bytearray()
    for s in strings:
        v=s.encode('utf-16-le'); n=len(v)//2
        offsets.append(len(payload))
        if n>=32768:payload.extend(struct.pack('<HH',0x8000|(n>>16),n&65535))
        else:payload.extend(struct.pack('<H',n))
        payload.extend(v+b'\0\0')
    payload.extend(bytes((-len(payload))%4))
    start=28+4*len(strings)
    return struct.pack('<HHIIIIII',1,28,start+len(payload),len(strings),0,0,start,0)+struct.pack('<'+'I'*len(strings),*offsets)+payload

def patch_manifest(data):
    cs=list(chunks(data)); assert cs[0][0]==1 and cs[1][0]==0x180
    strings=pool_strings(cs[0][2])
    result=[]; count=0
    for typ,h,chunk in cs[2:]:
        if typ==0x102:
            _,name,astart,asz,acount=struct.unpack_from('<IIHHH',chunk,h)
            if strings[name]=='manifest':
                b=bytearray(chunk); attrs={}
                for i in range(acount):
                    q=h+astart+i*asz
                    _,ni,raw,ts,res,dt,num=struct.unpack_from('<IIIHBBI',b,q)
                    attrs[strings[ni]]=(q,raw,dt,num)
                assert attrs['package'][2]==3 and strings[attrs['package'][3]]=='com.kannova.app'
                q,raw,dt,num=attrs['versionCode'];assert dt==16 and num==BASE_CODE
                struct.pack_into('<I',b,q+16,VERSION_CODE)
                q,raw,dt,num=attrs['versionName'];assert dt==3 and strings[num]==BASE_NAME
                # Append a distinct string and change only the manifest attribute. Do not globally replace strings.
                replacement=len(strings); strings.append(VERSION_NAME)
                if raw!=NO_INDEX: struct.pack_into('<I',b,q+8,replacement)
                struct.pack_into('<I',b,q+16,replacement)
                chunk=bytes(b); count+=1
        result.append(chunk)
    assert count==1
    body=make_pool(strings)+cs[1][2]+b''.join(result)
    return struct.pack('<HHI',3,8,len(body)+8)+body

def alignment_for(info):
    if info.compress_type!=zipfile.ZIP_STORED:return 1
    if info.filename.startswith('lib/') and info.filename.endswith('.so'):return 16384
    return 4

def aligned_info(out, original):
    info=copy.copy(original); info.extra=b''
    align=alignment_for(info); pos=out.fp.tell()+30+len(info.filename.encode('utf8'))
    if align>1 and pos%align:
        pad=(-(pos+4))%align
        info.extra=struct.pack('<HH',0xD935,pad)+bytes(pad)
    return info

def build(base,dex,assets,output):
    assert file_hash(base)==BASE_SHA,'wrong signed 3.9a (392) baseline'
    new=dex.read_bytes()
    assert new[:4]==b'dex\n'
    changed=[]
    with zipfile.ZipFile(base) as src,zipfile.ZipFile(output,'w',allowZip64=False,compression=zipfile.ZIP_DEFLATED,compresslevel=6) as out:
        assert len(src.namelist())==len(set(src.namelist()))
        provided={'assets/'+str(p.relative_to(assets)):p for p in assets.rglob('*') if p.is_file()}
        assert all(n.startswith('assets/') and '..' not in Path(n).parts for n in provided)
        for original in src.infolist():
            name=original.filename
            if is_legacy_signature(name):continue
            old=src.read(name); payload=old
            if name==APP_DEX:payload=new
            elif name==MANIFEST:payload=patch_manifest(old)
            elif name in provided:payload=provided[name].read_bytes()
            if payload!=old:changed.append(name)
            out.writestr(aligned_info(out,original),payload)
        for name in sorted(set(provided)-set(src.namelist())):
            info=zipfile.ZipInfo(name); info.compress_type=zipfile.ZIP_DEFLATED
            out.writestr(info,provided[name].read_bytes())
            changed.append(name)
    assert APP_DEX in changed and MANIFEST in changed
    print('Expected patched payloads:',', '.join(changed))
    print('Unsigned APK:',output,output.stat().st_size,'bytes')

if __name__=='__main__':
    p=argparse.ArgumentParser()
    for arg in ['base','app-dex','assets','output']:p.add_argument('--'+arg,type=Path,required=True)
    a=p.parse_args();build(a.base,a.app_dex,a.assets,a.output)
