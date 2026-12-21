#!/usr/bin/env python3
"""Find new unresolved internal smali method/field references relative to baseline.
External platform/library classes are intentionally not checked; runtime tests complement this.
"""
import pathlib,re,sys,os,zipfile,struct,functools
PREFIX='Lcom/kannova/app/'
inherited_android = {
    ('Lcom/kannova/app/AirInput$Cursor;',m) for m in (
        'getBounds()Landroid/graphics/Rect;','invalidateSelf()V','setBounds(IIII)V')
} | {
    ('Lcom/kannova/app/AirRemoteService;',m) for m in (
        'getSystemService(Ljava/lang/Class;)Ljava/lang/Object;', 'startForeground(ILandroid/app/Notification;)V',
        'startForeground(ILandroid/app/Notification;I)V','stopForeground(I)V','stopSelfResult(I)Z')
} | {
    ('Lcom/kannova/app/MainActivity;',m) for m in (
        'getWindow()Landroid/view/Window;', 'getApplicationContext()Landroid/content/Context;', 'hasWindowFocus()Z', 'getPackageManager()Landroid/content/pm/PackageManager;', 'getSystemService(Ljava/lang/Class;)Ljava/lang/Object;', 'checkSelfPermission(Ljava/lang/String;)I','isDestroyed()Z','isFinishing()Z','requestPermissions([Ljava/lang/String;I)V')
}

def scan(root):
    classes={}
    for p in pathlib.Path(root).rglob('*.smali'):
        txt=p.read_text()
        cls=re.search(r'^\.class (?:[^\n]* )?(L[^;]+;)$',txt,re.M)
        if not cls:continue
        cls=cls.group(1)
        if not cls.startswith(PREFIX):continue
        defs=set(re.findall(r'^\.method [^\n]*?([^\s]+\([^\n]*\)[^\s]+)$',txt,re.M))
        defs.update(re.findall(r'^\.field [^\n]*?([^\s=]+:[^\s=]+)(?:\s|$)',txt,re.M))
        # inherited methods and interfaces are resolved recursively within app classes
        sup=re.search(r'^\.super (L[^;]+;)',txt,re.M)
        interfaces=re.findall(r'^\.implements (L[^;]+;)',txt,re.M)
        classes[cls]=(defs,[sup.group(1)]*bool(sup)+interfaces if sup else interfaces,txt,p)
    return classes
# Optional exact Android platform hierarchy resolution. Do not wave through
# every Android method just because its declaring app class extends Activity.
sdk_path=os.environ.get("ANDROID_JAR")
sdk=zipfile.ZipFile(sdk_path) if sdk_path else None
@functools.lru_cache(maxsize=None)
def platform_class(cls):
    if sdk is None or not cls.startswith("Landroid/"):return None
    try:data=sdk.read(cls[1:-1]+".class")
    except KeyError:return None
    pos=0
    def read(fmt):
        nonlocal pos
        result=struct.unpack_from(">"+fmt,data,pos);pos+=struct.calcsize(">"+fmt)
        return result[0] if len(result)==1 else result
    assert read("I")==0xcafebabe
    read("HH")
    count=read("H");pool=[None]*count;i=1
    while i<count:
        kind=read("B")
        if kind==1:
            n=read("H");pool[i]=data[pos:pos+n].decode("utf-8","replace");pos+=n
        elif kind in (3,4):pos+=4
        elif kind in (5,6):pos+=8;i+=1
        elif kind in (7,8,16,19,20): pool[i]=read("H")
        elif kind in (9,10,11,12,17,18):pos+=4
        elif kind==15:pos+=3
        else:raise ValueError("unsupported constant pool type "+str(kind))
        i+=1
    flags,self_idx,parent=read("HHH"); parents=[]
    def classname(idx):return "L"+pool[pool[idx]]+";"
    if parent:parents.append(classname(parent))
    for _ in range(read("H")):parents.append(classname(read("H")))
    members=set()
    for sep in (":",""):
        for _ in range(read("H")):
            flags,name,desc,attrs=read("HHHH")
            if (flags&0x0002)==0:members.add(pool[name]+sep+pool[desc])
            for _ in range(attrs):read("H");size=read("I");pos+=size
    return members,parents

def check(classes):
    def known(c,m,visited):
        if c in visited:return False
        visited=visited|{c}
        if c not in classes:
            plat=platform_class(c)
            if not plat:return False
            d,s=plat
            return m in d or any(known(x,m,visited) for x in s)
        d,s,_,_=classes[c]
        if m in d:return True
        return any(known(x,m,visited) for x in s)
    misses=set()
    for cls,(_,_,txt,p) in classes.items():
        for m in re.finditer(r'(Lcom/kannova/app/[^;\s]+;)->([^\s,}]+)',txt):
            target,member=m.groups()
            if not known(target,member,set()) and (target, member) not in inherited_android:
                misses.add((cls,target,member))
    return misses
a,b=map(scan,sys.argv[1:])
missing=check(b)-check(a)
print('New unresolved internal references:',len(missing))
for m in sorted(missing):print(*m)
if missing:sys.exit(1)
