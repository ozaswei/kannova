#!/usr/bin/env python3
"""Method-specific guarded edits. Does not replace other reconstructed browser/lifecycle methods."""
from pathlib import Path
import re,json
ROOT=Path(__file__).resolve().parents[2]
SMALI=ROOT/'smali-39/com/kannova/app'
changed={}

def read(name):return changed.get(name,(SMALI/name).read_text())
def save(name,text):changed[name]=text

def one(text,old,new,what):
    if old not in text or text.count(old)!=1:raise RuntimeError(f'{what}: expected exactly one anchor; found {text.count(old)}')
    return text.replace(old,new,1)

def method(name,sig,fn):
    text=read(name);pattern=re.compile(r'(?m)^\.method [^\n]*'+re.escape(sig)+r'\n[\s\S]*?^\.end method$')
    matches=list(pattern.finditer(text));assert len(matches)==1,(name,sig,len(matches));m=matches[0];new=fn(m.group());save(name,text[:m.start()]+new+text[m.end():])

def entry(text,code):
    r=re.search(r'(?m)^    \.(?:registers|locals) \d+\n',text);assert r
    return text[:r.end()]+'\n'+code+'\n'+text[r.end():]

b='GeckoBrowser.smali'
s=read(b);s=one(s,'.field disposed:Z','.field disposed:Z\n\n.field voice399:Lcom/kannova/app/VoiceControl399;',b+' field');save(b,s)
anchor='    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoSession;->setPermissionDelegate(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;)V\n'
method(b,'<init>(Lcom/kannova/app/MainActivity;)V',lambda s:one(s,anchor,anchor+'\n    invoke-static {p0}, Lcom/kannova/app/VoiceControl399;->attach(Lcom/kannova/app/GeckoBrowser;)V\n',b+' attach'))
for sig,call in [('destroy()V','dispose'),('onPause()V','pause')]:
    method(b,sig,lambda s,call=call:entry(s,f'    invoke-static {{p0}}, Lcom/kannova/app/VoiceControl399;->{call}(Lcom/kannova/app/GeckoBrowser;)V'))
for file,sig,anchor,call in [
    ('GeckoBrowser$2.smali','onPageStart(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V','    invoke-static {v0,p2}, Lcom/kannova/app/NavGuard39a;->pageStart(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)V','    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->pageStart(Lcom/kannova/app/GeckoBrowser;)V'),
    ('GeckoBrowser$1.smali','onLocationChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)V','    invoke-static {v0, p2}, Lcom/kannova/app/NavGuard39a;->location(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)V','    invoke-static {v0, p2}, Lcom/kannova/app/VoiceControl399;->location(Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)V')]:
    method(file,sig,lambda s:one(s,anchor,anchor+'\n'+call,file))
perm='GeckoBrowser$6.smali';owner='Lcom/kannova/app/GeckoBrowser$6;->this$0:Lcom/kannova/app/GeckoBrowser;'
for sig,args,target,descriptor in [
('onAndroidPermissionsRequest(Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;)V','p0 .. p3','androidRequest','Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$Callback;'),
('onMediaPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;)V','p0 .. p5','mediaRequest','Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;[Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaSource;Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$MediaCallback;')]:
    def replace(s):return f'{s.splitlines()[0]}\n    .locals 0\n\n    iget-object p0, p0, {owner}\n    invoke-static/range {{{args}}}, Lcom/kannova/app/VoiceControl399;->{target}(Lcom/kannova/app/GeckoBrowser;{descriptor})V\n    return-void\n.end method'
    method(perm,sig,replace)
anchor='    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V\n'
method('MainActivity.smali','onRequestPermissionsResult(I[Ljava/lang/String;[I)V',lambda s:one(s,anchor,anchor+'''\n    invoke-static {p0, p1, p2, p3}, Lcom/kannova/app/VoiceControl399;->androidResult(Lcom/kannova/app/MainActivity;I[Ljava/lang/String;[I)Z
    move-result v0
    if-eqz v0, :voice399_legacy_permission
    return-void
    :voice399_legacy_permission
''','permission result'))
anchor='    invoke-static {p0}, Lcom/kannova/app/AirTrustUi;->settings(Lcom/kannova/app/AirPanel;)V\n'
method('AirPanel.smali','settings()V',lambda s:one(s,anchor,anchor+'    invoke-static {p0}, Lcom/kannova/app/VoiceCompanion399;->settings(Lcom/kannova/app/AirPanel;)V\n','air settings'))
file='DeviceCheck.smali';s=read(file)
# Keep previous device, viewport, and app-exit information. Add direction-aware inventory and local route chooser.
for anchor in ['    invoke-virtual {p0, p2, p1}, Lcom/kannova/app/MainActivity;->message(Ljava/lang/String;Ljava/lang/String;)V']:
    assert s.count(anchor)==2,(file,'diagnostic callbacks',s.count(anchor))
    s=s.replace(anchor,'    invoke-static {p0, p2, p1}, Lcom/kannova/app/VoiceControl399;->showReport(Lcom/kannova/app/MainActivity;Ljava/lang/String;Ljava/lang/String;)V')
old='Air Remote phone microphone relay is not implemented.';s=one(s,old,'The optional phone voice companion is a separate Discord call, not a TV browser microphone.',file+' note')
js=(ROOT/'helpers/voice/VoiceDiagnostics399.js').read_text().strip().replace('\n',' ')
match=re.findall(r'(?m)^    const-string p0, ".*Microphone API.*"$',s);assert len(match)==1
# JSON encoding is compatible with smali string escaping here (ASCII and \u escapes).
s=one(s,match[0],'    const-string p0, '+json.dumps(js,ensure_ascii=True),file+' diagnostic JS');save(file,s)
# Run after guarded renderer-recovery reconstruction. A crashed current session must release voice state.
for sig,line in [('onCrash',84),('onKill',85)]:
    file='GeckoBrowser$3.smali'
    method(file,sig+'(Lorg/mozilla/geckoview/GeckoSession;)V',lambda s,line=line:one(s,
       f'    :k399_accept\n\n    .line {line}\n',
       '    :k399_accept\n\n    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$3;->this$0:Lcom/kannova/app/GeckoBrowser;\n    invoke-static {v0}, Lcom/kannova/app/VoiceControl399;->dispose(Lcom/kannova/app/GeckoBrowser;)V\n\n'+f'    .line {line}\n',file+' crash cleanup'))
# Dead callbacks that previously granted the first offered source must not remain callable.
s=read(perm);s,n=re.subn(r'(?m)^\.method (?:static synthetic|synthetic) lambda\$onMediaPermissionRequest\$[^\n]*\n[\s\S]*?^\.end method\n\n','',s);assert n==3,n;save(perm,s)
old_lambdas=[f'GeckoBrowser$6$$ExternalSyntheticLambda{i}.smali' for i in range(3)]
for filename in old_lambdas:
    assert (SMALI/filename).exists(),filename
    refs=[x.name for x in SMALI.glob('*.smali') if x.name!=filename and x.stem not in [Path(n).stem for n in old_lambdas] and Path(filename).stem in read(x.name)]
    assert not refs,refs
for name,text in changed.items():(SMALI/name).write_text(text)
for filename in old_lambdas:(SMALI/filename).unlink()
print('Patched voice hooks:',', '.join(sorted(changed)))
