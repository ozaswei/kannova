#!/usr/bin/env python3
"""Rename the single package name field of the immutable Android resource table.

Retains package numeric ID 0x7f, resource type/entry IDs, all values/configs,
all resource strings and offsets, every other byte. This corresponds to AAPT2's
separate --rename-resources-package identity operation.
"""
import argparse,struct,pathlib,hashlib,zipfile
OLD='com.kannova.app';NEW='com.kannova.app.edition'

def patch(data):
    typ,h,size,count = struct.unpack_from('<HHII',data)
    assert typ==2 and h==12 and size==len(data) and count==1
    p=h;found=[]
    while p<len(data):
        t,header,s=struct.unpack_from('<HHI',data,p)
        assert s>=header>=8 and p+s<=len(data) and s%4==0
        if t==0x0200:
            assert header in (284,288) and struct.unpack_from('<I',data,p+8)[0]==0x7f
            found.append(p+12)
        p+=s
    assert p==len(data) and len(found)==1
    offset=found[0];before=data[offset:offset+256]
    old=OLD.encode('utf-16-le');new=NEW.encode('utf-16-le')
    assert before==old.ljust(256,b'\0') and len(new)<254 and data.count(old)==1
    out=data[:offset]+new.ljust(256,b'\0')+data[offset+256:]
    assert len(out)==len(data) and out[:offset]==data[:offset] and out[offset+256:]==data[offset+256:]
    print(f'Resource package name field offset={offset}; id=0x7f, fixed length=256 bytes')
    return out

if __name__=='__main__':
    a=argparse.ArgumentParser()
    a.add_argument('input',type=pathlib.Path)
    a.add_argument('output',type=pathlib.Path)
    x=a.parse_args()
    if zipfile.is_zipfile(x.input):
        with zipfile.ZipFile(x.input) as z: old=z.read('resources.arsc')
    else:old=x.input.read_bytes()
    revised=patch(old);x.output.write_bytes(revised)
    print('Original sha256',hashlib.sha256(old).hexdigest())
    print('Edition sha256',hashlib.sha256(revised).hexdigest())
