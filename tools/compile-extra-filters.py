#!/usr/bin/env python3
"""Compile conservative, typed/domain EasyList additions without interpreting
arbitrary JS, regex, redirect-resource substitutions or unsupported modifiers.
Output stays separate from 3.9's six-column host-rule update protocol.
"""
from pathlib import Path
from collections import Counter, defaultdict
import json, re, sys, ipaddress

base=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent/'assets'
out=base/'kannova-extension'
types={
 'script':1, 'image':2, 'stylesheet':4, 'object':8, 'xmlhttprequest':16,
 'subdocument':32, 'media':64, 'font':128, 'ping':256, 'websocket':512,
 'other':1024, 'document':2048,
}
host_re=re.compile(r'[a-z0-9](?:[a-z0-9.-]*[a-z0-9])?\.[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\Z')
def host_ok(h):
    return bool(len(h)<=253 and host_re.fullmatch(h) and all(0<len(x)<=63 and not x.startswith('-') and not x.endswith('-') for x in h.split('.')))
def suffix(h,d):
    return h==d or h.endswith('.'+d)
def apex_candidate(h):
    # No broad known SLD suffixes or literal IPs in the native popup deny set.
    if not host_ok(h): return False
    try: ipaddress.ip_address(h); return False
    except ValueError: pass
    p=h.split('.')
    return not(len(p)==2 and len(p[1])==2 and p[0] in ('co','com','net','org','ac','gov','edu','mil','nom'))
def parse_line(line):
    if not line or line.startswith(('!','[')) or any(x in line for x in ('##','#@#','#?#','#@?#','#%#')):return
    exc=line.startswith('@@')
    raw=line[2:] if exc else line
    if '$' in raw: pattern,opt=raw.split('$',1); opts=opt.split(',')
    else:pattern=raw;opts=[]
    return pattern,opts,exc

lines=[]
for filename,tracker in [('easylist.txt',0),('easyprivacy.txt',1)]:
    for line in (base/filename).read_text(encoding='utf-8').splitlines():
        line=line.strip()
        parsed=parse_line(line)
        if parsed: lines.append((*parsed,tracker))
disabled={(p, tuple(sorted(o for o in opts if o!='badfilter')),e)
  for p,opts,e,_ in lines if 'badfilter' in opts}

def usable(pat,opts,exc,tracker):
    if (pat,tuple(sorted(opts)),exc) in disabled:return
    plus=minus=third=first=case=0
    include=[];exclude=[];has_extra=False;native_popup=False
    popup=any(x in ('popup','popunder') for x in opts)
    for x in opts:
        if x in ('third-party','3p'):third=1
        elif x in ('~third-party','1p'):first=1
        elif x=='match-case':case=1;has_extra=True
        elif x in ('popup','popunder'):native_popup=True;has_extra=True
        elif x=='important':
            # Honor ordinary exceptions even in presence of an important rule,
            # matching the older app's more conservative priority policy.
            pass
        elif x in types:plus |= types[x]; has_extra=True
        elif x.startswith('~') and x[1:] in types:minus |= types[x[1:]];has_extra=True
        elif x.startswith('domain=') and not include and not exclude:
            has_extra=True
            for raw in x[7:].split('|'):
                d=raw[1:] if raw.startswith('~') else raw
                d=d.lower()
                if not host_ok(d):return
                (exclude if raw.startswith('~') else include).append(d)
        else:return
    if third and first or plus&minus:return
    # Never reinterpret a $popup rule as a subresource wildcard.
    if native_popup and not plus:return
    if pat.startswith('||'):
        m=re.match(r'\|\|([A-Za-z0-9.-]+)(.*)',pat)
        if not m:return
        h,path=m.groups();h=h.lower()
        if not host_ok(h):return
        # Exactly domain-anchored separator or pathname. A host-only string
        # without the ABP separator cannot be reduced to an exact domain.
        if path=='^':path=''
        elif not path.startswith('/'):return
        generic=False
    else:
        # A small list of explicitly typed, highly specific generic popup
        # script paths, not arbitrary generic advertising patterns.
        if not re.search(r'(?:popunder|popupads|popup[_-]?(?:ad|code))',pat,re.I):return
        if not pat.startswith('/') or not plus or plus & ~(types['script']|types['subdocument']):return
        h='';path=pat;generic=True;has_extra=True
    sep=path.endswith('^');end=path.endswith('|')
    if sep or end:path=path[:-1]
    if not path and (sep or end):return
    # Limited glob with at most one * and non-empty left and right segments;
    # no raw regular expressions, wildcards in hostnames or internal separators.
    if len(path)>240 or any(x in path for x in '^|\n\r') or path.count('*')>1:return
    if '*' in path:
        l,r=path.split('*')
        if len(l)<2 or len(r)<2 or generic:return
        has_extra=True
    if end:has_extra=True
    if generic and ('?' in path or '*' in path):return
    if not case:path=path.lower()
    if not has_extra:return # unchanged basic format handles it
    # For balanced filtering, first party blocks require explicit type+
    # context scope or high-confidence generic popup script.
    scope=bool(first or include or generic)
    # Masks and flags preserve both positive and negative type modifiers.
    row=[path, int(exc),third,first,tracker,int(sep),int(end),case,plus,minus,include,exclude,int(scope)]
    return h,row

domains=defaultdict(list); generic=[]; seen=set();stats=Counter()
for p,o,e,t in lines:
    x=usable(p,o,e,t)
    if x is None:continue
    h,row=x;key=(h,json.dumps(row,separators=(',',':')))
    if key in seen:continue
    seen.add(key)
    if h:domains[h].append(row)
    else:generic.append(row)
    stats['exception' if e else 'block']+=1
    if not h:stats['generic']+=1

# Only unconditional exact popup host denial; exclude *all* domains that
# overlap any host-specific exception even if that exception is path-scoped.
# Native caller also exempts source domains in generic popup exceptions.
hosts=set(); popup_exceptions=[]; generic_source=set()
for p,o,e,t in lines:
    if not any(x in ('popup','popunder') for x in o):continue
    m=re.match(r'\|\|([A-Za-z0-9.-]+)',p)
    if e:
        if m and host_ok(m.group(1).lower()):
            popup_exceptions.append(m.group(1).lower())
        for x in o:
            if x.startswith('domain=') and (not m or not host_ok(m.group(1).lower())):
                generic_source.update(d for d in x[7:].split('|') if host_ok(d))
        continue
    m=re.fullmatch(r'\|\|([a-z0-9.-]+)\^',p)
    if m and len(o)==1 and o[0] in ('popup','popunder') and apex_candidate(m.group(1)):
        hosts.add(m.group(1))
hosts={h for h in hosts if not any(suffix(h,e) or suffix(e,h) for e in popup_exceptions)}
out.mkdir(parents=True,exist_ok=True)
(out/'extra-network-rules.json').write_text(json.dumps({'schema':1,'domains':dict(sorted(domains.items())),'generic':generic},separators=(',',':')),encoding='utf-8')
(out/'popup-hosts.txt').write_text(''.join(h+'\n' for h in sorted(hosts)),encoding='utf-8')
print(f"Advanced network: {len(seen)} rules ({stats['block']} blocks, {stats['exception']} exceptions); {len(domains)} hosts + {len(generic)} narrow generic script rules")
print(f"Exact popup deny set: {len(hosts)} hosts; {len(popup_exceptions)} destination exceptions excluded")
print("Generic exception source domains:", ','.join(sorted(generic_source)))
