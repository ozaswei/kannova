#!/usr/bin/env python3
"""Attach paired-phone policy to Main Control's address field, immediately at creation."""
from pathlib import Path
p = Path(__file__).resolve().parents[2]/'smali-39/com/kannova/app/ControlCenter.smali'
s = p.read_text()
anchor = '    iput-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;\n'
hook = '    invoke-static {v3, v1}, Lcom/kannova/app/AirUi39a;->configureEditor(Lcom/kannova/app/MainActivity;Landroid/widget/EditText;)V\n'
assert s.count(anchor)==1, 'unexpected address construction'
assert '    iget-object v3, v0, Lcom/kannova/app/ControlCenter;->a:Lcom/kannova/app/MainActivity;\n\n    invoke-direct {v1, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V\n\n'+anchor in s, 'unexpected register ownership'
if anchor+hook not in s:
    assert hook not in s, 'unexpected existing hook'
    p.write_text(s.replace(anchor,anchor+hook))
print('PASS MainControl late editor hook present at safe point')
