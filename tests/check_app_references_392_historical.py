#!/usr/bin/env python3
"""Find new unresolved internal smali method/field references relative to baseline.
External platform/library classes are intentionally not checked; runtime tests complement this.
"""
import pathlib,re,sys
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
def check(classes):
    def known(c,m,visited):
        if c in visited:return False
        visited=visited|{c}
        if c not in classes:return False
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
