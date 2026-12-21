#!/usr/bin/env python3
"""Apply separate edition routing scheme on a *copied* 411 source tree only."""
from pathlib import Path
import argparse
RULES={
 'smali-39/com/kannova/app/MainActivity.smali':[
 ('"kannova://open"','"kannova-edition://open"',1),
 ('const-string v0, "kannova"','const-string v0, "kannova-edition"',1)],
 'smali-39/com/kannova/app/AirLinkProtocol.smali':[
 ('"kannova://pair#"','"kannova-edition://pair#"',1)],
 'smali-39/com/kannova/app/AirLinkProtocol$Ticket.smali':[
 ('"kannova://pair#"','"kannova-edition://pair#"',2)],
 'helpers/AirLinkProtocol.java':[
 ('"kannova://pair#"','"kannova-edition://pair#"',1)],
}
def patch(root):
    root=root.resolve()
    assert root.name=='source' or root.name.startswith('edition-source'),root
    assert 'target411' not in root.parts, 'Refusing to modify preserved build 411'
    staged={}
    for file,rules in RULES.items():
        p=root/file;data=p.read_text()
        for old,new,count in rules:
            assert data.count(old)==count,(file,old,count,data.count(old))
            data=data.replace(old,new)
        staged[p]=data
    for p,data in staged.items():
        p.write_text(data);print('Patched just scheme string(s):',p.relative_to(root))
if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('source',type=Path)
    patch(parser.parse_args().source)
