"""Minimal method-wise integration; don't overwrite unrelated edits."""
from pathlib import Path
import re
root=Path(__file__).resolve().parents[2]
pkg=root/'smali-39/com/kannova/app'

def change(file,method,fn):
    path=pkg/file
    s=path.read_text()
    marker='.method '+method
    n=s.index(marker); end=s.index('.end method',n)+len('.end method')
    original=s[n:end]; patched=fn(original)
    if patched==original:raise RuntimeError("No change "+file+" "+method)
    path.write_text(s[:n]+patched+s[end:])

def insert_once(old,anchor,value):
    if old.count(anchor)!=1:raise ValueError(anchor)
    return old.replace(anchor,anchor+value,1)

helper='Lcom/kannova/app/Upstream399;'
b='Lcom/kannova/app/GeckoBrowser;'
a='Lcom/kannova/app/MainActivity;'

# Constructor hook after the main Gecko session really opened.
change('GeckoBrowser.smali','constructor <init>(Lcom/kannova/app/MainActivity;)V',
    lambda m:insert_once(m,'    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V\n',
    f'\n    invoke-static {{p0}}, {helper}->attach({b})V\n'))
# Add separate cosmetic and sponsor configuration while retaining level.
change('GeckoBrowser.smali','config()V',lambda m:insert_once(m,
    '    :goto_59\n    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;\n\n    move-result-object v0\n',
    f'\n    invoke-static {{p0,v0,v4}}, {helper}->config({b}Lorg/json/JSONObject;I)V\n'))
# Lifecycle notification, preserving prior media / current-session guards.
for method,val,anchor in [
    ('onResume()V','v1','    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V\n'),
    ('onPause()V','v1','    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V\n'),
    ('beginNativeMedia399()V','v2','    invoke-virtual {v0,v2}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V\n')]:
    change('GeckoBrowser.smali',method,lambda m, v=val,an=anchor:insert_once(m,an,
        f'\n    invoke-static {{p0,{v}}}, {helper}->active({b}Z)V\n'))
change('GeckoBrowser.smali','destroy()V',lambda m:insert_once(m,'    :k399_destroy\n',
    f'    const/4 v0,0x0\n    invoke-static {{p0,v0}}, {helper}->active({b}Z)V\n'))

# Privacy: existing panel stays the same; add manager after existing controls.
change('ControlCenter.smali','privacy()V',lambda m:insert_once(m,
    '    invoke-virtual {p0, v0, v2, v2, v1}, Lcom/kannova/app/ControlCenter;->grid([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/kannova/app/MainActivity$Choice;)V\n',
    f'\n    invoke-static {{p0}}, {helper}->appendPrivacy(Lcom/kannova/app/ControlCenter;)V\n'))

# Sponsor delivery uses typed verified port messages instead of arbitrary JS.
change('MainActivity.smali','installSponsors(Ljava/lang/String;Lorg/json/JSONArray;)V',lambda m:
    f'.method installSponsors(Ljava/lang/String;Lorg/json/JSONArray;)V\n    .registers 3\n    invoke-static {{p0,p1,p2}}, {helper}->sponsors({a}Ljava/lang/String;Lorg/json/JSONArray;)V\n    return-void\n.end method')
change('MainActivity.smali','clearSponsors()V',lambda m:
    f'.method clearSponsors()V\n    .registers 1\n    invoke-static {{p0}}, {helper}->clearSponsors({a})V\n    return-void\n.end method')
# Ensure native cache and lookup admission excludes upstream-ready/private/site exceptions.
change('MainActivity.smali','maybeSponsors(Ljava/lang/String;)V',lambda m:insert_once(m,'    .registers 5\n',
    f'\n    invoke-static {{p0,p1}}, {helper}->sponsorAllowed({a}Ljava/lang/String;)Z\n    move-result v0\n    if-nez v0,:k399_sponsor_ok\n    invoke-virtual {{p0}}, {a}->clearSponsors()V\n    return-void\n    :k399_sponsor_ok\n'))
# Preserve original action mapping while clarifying app-only effects.
change('MainActivity.smali','playbackIsolation()V',lambda m:
    m.replace('Playback isolation','Kannova-only playback isolation')
     .replace('All content filtering and themes off (temporary)','Kannova content filters and themes off (temporary)')
     .replace('SponsorBlock off only','Kannova sponsor fallback off only')
     .replace('Cosmetic filtering off','Kannova cosmetic filtering off')
     .replace('Normal protection','Normal Kannova protection'))
