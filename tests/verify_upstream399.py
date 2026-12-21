#!/usr/bin/env python3
"""Verify pinned bytes, signed entry hashes, manifest hash and CMS integrity.
No trust-store/Gecko signature classification or functioning extension claim."""
import base64, hashlib, json, pathlib, subprocess, tempfile, zipfile, sys

root=pathlib.Path(sys.argv[1]) if len(sys.argv)>1 else pathlib.Path(__file__).resolve().parent.parent/'assets'/'upstream-extensions'
expected=[
 ('ublock-origin-1.77.4.xpi','5ffd52b863d5a02a639423e90252f7a7f8866c5599e360970f4d1f69dfc4b74a','uBlock0@raymondhill.net','1.77.4'),
 ('sponsorblock-6.1.7.xpi','0d50e1632c6f15ee15a543e670e1c572974605a5c02622916e08e026803df83f','sponsorBlocker@ajay.app','6.1.7'),
]
def sections(data):
    normalized=data.replace(b'\r\n',b'\n').replace(b'\n ',b'')
    return [dict(row.split(b': ',1) for row in part.split(b'\n') if row) for part in normalized.strip().split(b'\n\n')]
def sha(data): return base64.b64encode(hashlib.sha256(data).digest())
for filename,digest,addon_id,version in expected:
    path=root/filename
    assert hashlib.sha256(path.read_bytes()).hexdigest()==digest
    with zipfile.ZipFile(path) as z:
        assert z.testzip() is None
        assert len(set(z.namelist()))==len(z.namelist())
        mf=z.read('META-INF/manifest.mf')
        sf=z.read('META-INF/mozilla.sf')
        assert sections(sf)[0][b'SHA256-Digest-Manifest']==sha(mf)
        signed=set()
        for s in sections(mf)[1:]:
            name=s[b'Name'].decode()
            assert name not in signed
            assert s[b'SHA256-Digest']==sha(z.read(name)),name
            signed.add(name)
        actual={n for n in z.namelist() if not n.startswith('META-INF/') and not n.endswith('/')}
        assert actual<=signed,actual-signed
        assert len(z.read('META-INF/cose.sig'))>0
        assert len(z.read('META-INF/cose.manifest'))>0
        m=json.loads(z.read('manifest.json'))
        info=m.get('browser_specific_settings') or m.get('applications')
        assert info['gecko']['id']==addon_id and m['version']==version
        with tempfile.TemporaryDirectory() as tmp:
            tmp=pathlib.Path(tmp);(tmp/'signature').write_bytes(z.read('META-INF/mozilla.rsa'));(tmp/'content').write_bytes(sf)
            proc=subprocess.run(['openssl','cms','-verify','-binary','-inform','DER','-in',str(tmp/'signature'),'-content',str(tmp/'content'),'-noverify','-out','/dev/null'],capture_output=True)
            assert proc.returncode==0,proc.stderr
        print(f'PASS {filename}: pinned SHA, {len(actual)} signed payload members, manifest digest, CMS signature integrity (without trust-chain verification)')
