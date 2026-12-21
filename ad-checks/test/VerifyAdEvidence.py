"""Check internal consistency of the recorded test evidence. Use Python 3.9+."""
from pathlib import Path
import json
d=Path(__file__).resolve().parents[1]/"evidence"
def rows(name):
    return [json.loads(line) for line in (d/name).read_text().splitlines()]
w=json.loads((d/"ug2.json").read_text())
assert w['native_uBO_interception']=='PASS'
for phase in ("A0","B","A1"):
    n=w['counts'][phase]
    assert n['normal.js']==n['page.html']==1 and n['popupads.js']==int(phase!='B')
print("Consistent Android fixture report across all three phases")
t=rows('paired-tags.jsonl')
assert len(t)==144 and len(set(x['name'] for x in t))==16
assert sum(x['ubo'] for x in t)==12 and all(not x['before'] and x['ubo']==x['early']==x['configured']==x['after'] for x in t)
print("All 144 static request decisions agree after configuration")
s=rows('compareearly.jsonl')
assert len(s)==24 and sum(x['current'] for x in s)==10 and all(x['current']==x['after'] and not x['early'] for x in s)
print("All 24 pre-configuration timing decisions agree with the configured reference")
r=rows('engine.jsonl')
for host in ("jc.oofierkouroi.qpon","example.com"):
    for typ in ('popup','popunder','main_frame'):
        results=[(x['preset'],x['result']) for x in r if x['type']==typ and x['host']==host]
        assert results==[(False,0),(True,int(host!='example.com'))],(host,typ,results)
print("All three destination cases changed, with no change to their controls")
pages=json.loads((d/'page-observations.json').read_text())
assert len(pages['stock'])==25 and len(pages['stock_with_ubo'])==5 and len(pages['retry'])==5
checks=pages['android_checks']
for n in ('installed','nativepatch'):
    v=checks[n]
    assert v['complete'] and not v['failed'] and not v['blocked'] and len(v['passed_steps'])==v['passed']
pop=checks['nativepatch']
assert pop['popup_page_successes']>=2
assert sum(s=='local touch 0' for s in pop['passed_steps'])==2
assert sum(s=='local touch 1' for s in pop['passed_steps'])==2
for phrase in ('Balanced asks', 'Maximum denied', 'no app prompt or page replacement'):
    assert any(s.startswith(phrase) for s in pop['passed_steps'])
print('Separate Android popup evidence includes the two controls and two page visits')
sc=checks['primary']
if sc.get('server_verification',{}).get('native_uBO_interception')=='PASS':
    assert sc['complete'] and not sc['failed'] and not sc['blocked']
    assert sc['server_verification']['counts']==w['counts']
    assert [s.split('primary=')[1] for s in sc['passed_steps'] if 'primary=' in s]==['true','false','true']
    assert any('native list fallback after removal' in s for s in sc['passed_steps'])
    print('Separate Android primary toggle and fallback records agree with the fixture')
else:
    print('No completed native primary setting verification')
