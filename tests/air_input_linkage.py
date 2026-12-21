"""Validate the packaged app descriptors used by the independently compiled receiver."""
from pathlib import Path
import re
smali = Path(__file__).resolve().parents[1] / 'smali-39/com/kannova/app'
targets = list(smali.glob('AirInput*.smali')) + list(smali.glob('AirUi39a*.smali')) + [smali/'AirCoords.smali']
refs = set()
for target in targets:
    refs.update(re.findall(r'Lcom/kannova/app/([^;]+);->(\S+)',target.read_text()))
assert len(refs) > 35
inherited = {
    'Landroid/graphics/drawable/Drawable;': {'getBounds()Landroid/graphics/Rect;','invalidateSelf()V','setBounds(IIII)V'},
    'Landroid/widget/ScrollView;': {'getHeight()I','smoothScrollBy(II)V','fullScroll(I)Z'},
    'Landroid/app/Activity;': {'getSystemService(Ljava/lang/Class;)Ljava/lang/Object;', 'hasWindowFocus()Z', 'getWindow()Landroid/view/Window;', 'getPackageManager()Landroid/content/pm/PackageManager;', 'isFinishing()Z'},
}
missing = []
for cls, sig in sorted(refs):
    data = (smali/(cls+'.smali')).read_text()
    if re.search(r'^\.(?:field|method)\b[^\n]* '+re.escape(sig)+r'(?= |$)',data,flags=re.M):
        continue
    parent = re.search(r'^\.super (\S+)', data, flags=re.M).group(1)
    if sig in inherited.get(parent,set()):
        continue
    missing.append((cls,sig))
assert not missing, missing
print('PASS',len(refs),'AirInput field and method references')
