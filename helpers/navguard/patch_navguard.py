#!/usr/bin/env python3
"""Narrow patches against exact recovered 3.9 app shard. Fail on unexpected anchors."""
from pathlib import Path
import re,os
base=Path(__file__).resolve().parents[2]/'smali-39/com/kannova/app'
def read(name):return (base/name).read_text()
def save(name,s):
    p=base/name
    t=p.with_name(p.name+'.nav39a-tmp')
    t.write_text(s);os.replace(t,p)
def one(s,old,new):
    assert s.count(old)==1,old
    return s.replace(old,new,1)
def method(s,signature,f):
    a=s.index(signature)
    b=s.index('.end method',a)+len('.end method')
    return s[:a]+f(s[a:b])+s[b:]
prefix='Lcom/kannova/app/'
guard=prefix+'NavGuard39a;'
b=prefix+'GeckoBrowser;'
a=prefix+'MainActivity;'
name='GeckoBrowser$1.smali';s=read(name)
if guard not in s:
    sig='.method public onLoadRequest('
    def load(m):
        return m[:m.index('    .line 59')]+f'''    iget-object v0, p0, {prefix}GeckoBrowser$1;->this$0:{b}
    invoke-static {{v0, p2}}, {guard}->load({b}Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;
    move-result-object v0
    return-object v0
.end method'''
    s=method(s,sig,load)
    m='''.method public onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;
    .registers 5
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$1;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0, p2, p3}, Lcom/kannova/app/NavGuard39a;->loadError(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)V
    const/4 v0, 0x0
    return-object v0
.end method

'''
    s=s.replace('.method public onLocationChange(',m+'.method public onLocationChange(',1)
    def loc(m):
        m=one(m,'.registers 5','.registers 6')
        return one(m,'    .line 71',f'''    iget-object v0, p0, {prefix}GeckoBrowser$1;->this$0:{b}
    invoke-static {{v0, p2}}, {guard}->location({b}Ljava/lang/String;)V

    .line 71''')
    s=method(s,'.method public onLocationChange(',loc);save(name,s)
name='GeckoBrowser$2.smali';s=read(name)
if guard not in s:
    def start(m):
        return one(m,'    .line 76',f'''    iget-object v0, p0, {prefix}GeckoBrowser$2;->this$0:{b}
    invoke-static {{v0,p2}}, {guard}->pageStart({b}Ljava/lang/String;)V

    .line 76''')
    s=method(s,'.method public onPageStart(',start)
    def stop(m):
        m=one(m,'    .line 77',f'''    iget-object v0, p0, {prefix}GeckoBrowser$2;->this$0:{b}
    invoke-static {{v0,p2}}, {guard}->pageStop({b}Z)V

    .line 77''')
        return m[:m.index('    :cond_22')]+'''    :cond_22
    return-void
.end method'''
    s=method(s,'.method public onPageStop(',stop)
    save(name,s)
name='GeckoBrowser$9$1.smali';s=read(name)
if guard not in s:
    s=one(s,'    :cond_87\n',f'''    :cond_87
    iget-object v0, p0, {prefix}GeckoBrowser$9$1;->this$1:{prefix}GeckoBrowser$9;
    iget-object v0, v0, {prefix}GeckoBrowser$9;->this$0:{b}
    invoke-static {{v0,p1}}, {guard}->media({b}Lorg/json/JSONObject;)Z
    move-result v0
    if-eqz v0, :nav39_continue
    return-void
    :nav39_continue
''')
    save(name,s)
name='GeckoBrowser.smali';s=read(name)
if '->nav39a' not in s and 'nav39a:'+guard not in s:
    s=one(s,'.field disposed:Z','.field disposed:Z\n\n.field nav39a:'+guard)
    for signature,func in [('loadUrl(Ljava/lang/String;)V','direct'),('goBack()V','direct'),('goForward()V','direct'),('reload()V','direct'),('destroy()V','dispose')]:
        def hook(m):
            lines=m.splitlines()
            loc=next(i for i,l in enumerate(lines) if l.strip().startswith('.registers'))
            lines[loc+1:loc+1]=['',f'    invoke-static {{p0}}, {guard}->{func}({b})V']
            return '\n'.join(lines)
        s=method(s,'.method '+signature,hook)
    def details(m):
        return one(m,'    return-object v0',f'''    invoke-static {{p0,v0}}, {guard}->appendMedia({b}Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0''')
    s=method(s,'.method mediaDetails()',details)
    save(name,s)
name='MainActivity.smali';s=read(name)
if guard not in s:
    def diag(m):
        m=one(m,'.registers 8','.registers 9')
        return one(m,'    filled-new-array/range {v0 .. v6}', '    const-string v7, "Connection diagnostics"\n\n    filled-new-array/range {v0 .. v7}')
    s=method(s,'.method diagnostic()V',diag)
    def diag_handler(m):
        return one(m,'    .line 0',f'''    const/4 v0, 0x7
    if-ne p1, v0, :nav39_other_diag
    invoke-static {{p0}}, {guard}->showDiagnostics({a})V
    return-void
    :nav39_other_diag
    .line 0''')
    s=method(s,'.method synthetic lambda$diagnostic$69$',diag_handler)
    save(name,s)
print('Native navigation bridge patched.')
