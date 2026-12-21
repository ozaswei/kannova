#!/usr/bin/env python3
"""Minimal binary-AXML migration of exact build 411 to 4.0 edition build 413.

Preserves every existing string/index, namespace, compiled resource reference, attribute
and element except the explicitly qualified identity values. No classes renamed.
"""
from __future__ import annotations
import argparse, collections, hashlib, struct, pathlib, zipfile

OLD='com.kannova.app'
NEW='com.kannova.app.edition'
NIL=0xffffffff

def chunks(data):
    assert struct.unpack_from('<HHI',data)==(3,8,len(data))
    p=8
    while p<len(data):
        typ,h,size=struct.unpack_from('<HHI',data,p)
        assert size>=h>=8 and size%4==0 and p+size<=len(data)
        yield typ,h,data[p:p+size]
        p+=size
    assert p==len(data)

def strings_from_pool(pool):
    count,styles,flags,start,style_start=struct.unpack_from('<IIIII',pool,8)
    assert styles==flags==style_start==0 and start==28+count*4
    result=[]
    for i in range(count):
        p=start+struct.unpack_from('<I',pool,28+i*4)[0]
        n=struct.unpack_from('<H',pool,p)[0];p+=2
        if n&32768:n=((n&32767)<<16)|struct.unpack_from('<H',pool,p)[0];p+=2
        q=p+n*2
        assert pool[q:q+2]==b'\0\0'
        result.append(pool[p:q].decode('utf-16-le'))
    return result

def pack_pool(strings):
    offsets=[];payload=bytearray()
    for s in strings:
        raw=s.encode('utf-16-le');n=len(raw)//2; offsets.append(len(payload))
        if n>=32768:payload.extend(struct.pack('<HH',0x8000|(n>>16),n&65535))
        else:payload.extend(struct.pack('<H',n))
        payload.extend(raw+b'\0\0')
    payload.extend(bytes((-len(payload))%4))
    start=28+4*len(strings)
    return struct.pack('<HHIIIIII',1,28,start+len(payload),len(strings),0,0,start,0)+struct.pack('<'+'I'*len(strings),*offsets)+payload

RULES={
    ('manifest','package',OLD):NEW,
    ('manifest','versionCode',411):413,
    ('permission','name',OLD+'.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION'):NEW+'.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION',
    ('uses-permission','name',OLD+'.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION'):NEW+'.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION',
    ('provider','authorities',OLD+'.clipboard'):NEW+'.clipboard',
    ('provider','authorities',OLD+'.androidx-startup'):NEW+'.androidx-startup',
    ('application','label','Kannova'):'Kannova 4.0 Edition',
    ('data','scheme','kannova'):'kannova-edition',
}
EXPECTED=collections.Counter({k:(2 if k==('data','scheme','kannova') else 1) for k in RULES})

def patch(data):
    cs=list(chunks(data));assert cs[0][0]==1 and cs[1][0]==0x180
    strings=strings_from_pool(cs[0][2]); original_len=len(strings)
    assert NEW not in strings and 'kannova-edition' not in strings
    counts=collections.Counter()
    # Confirm scheme occurrences are specifically existing open/pair links.
    scheme_hosts=[]
    result=[]
    for typ,h,chunk in cs[2:]:
        if typ==0x102:
            _,name,astart,asz,acount=struct.unpack_from('<IIHHH',chunk,h)
            assert asz==20
            element=strings[name]
            attrs=[]
            for i in range(acount):
                q=h+astart+i*asz
                ns,ni,raw,ts,res,dt,num=struct.unpack_from('<IIIHBBI',chunk,q)
                key=strings[ni]; value=strings[num] if dt==3 else num
                attrs.append((q,ns,key,raw,ts,res,dt,num,value))
            b=bytearray(chunk)
            for q,ns,key,raw,ts,res,dt,num,value in attrs:
                k=(element,key,value)
                if k not in RULES:continue
                new=RULES[k];counts[k]+=1
                assert ts==8 and res==0
                if key=='package':assert ns==NIL
                else:assert strings[ns]=='http://schemas.android.com/apk/res/android'
                if element=='data':
                    hosts=[a[-1] for a in attrs if a[2]=='host' and a[6]==3]
                    assert len(hosts)==1 and hosts[0] in ('open','pair')
                    scheme_hosts+=hosts
                if isinstance(new,str):
                    assert dt==3 and (raw==NIL or strings[raw]==value)
                    if new in strings[original_len:]:replacement=strings.index(new,original_len)
                    else:replacement=len(strings);strings.append(new)
                    if raw!=NIL:struct.pack_into('<I',b,q+8,replacement)
                    struct.pack_into('<I',b,q+16,replacement)
                else:
                    assert dt==0x10 and raw==NIL
                    struct.pack_into('<I',b,q+16,new)
            chunk=bytes(b)
        result.append(chunk)
    assert counts==EXPECTED,('unexpected identity manifest rule counts',counts)
    assert sorted(scheme_hosts)==['open','pair']
    body=pack_pool(strings)+cs[1][2]+b''.join(result)
    return struct.pack('<HHI',3,8,len(body)+8)+body

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('input',type=pathlib.Path,help='Exact build-411 APK or manifest binary')
    p.add_argument('output',type=pathlib.Path)
    a=p.parse_args()
    if zipfile.is_zipfile(a.input):
        with zipfile.ZipFile(a.input) as z: data=z.read('AndroidManifest.xml')
    else:data=a.input.read_bytes()
    updated=patch(data);a.output.write_bytes(updated)
    print('Input manifest sha256',hashlib.sha256(data).hexdigest())
    print('Edition manifest sha256',hashlib.sha256(updated).hexdigest())
    for k,n in EXPECTED.items():print(n, k, '=>', RULES[k])
