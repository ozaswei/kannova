#!/usr/bin/env python3
"""Targeted lifecycle patches for 3.9a. Run on the pristine 3.9 app smali only."""
from pathlib import Path
import re,sys
app=Path(sys.argv[1] if len(sys.argv)>1 else Path(__file__).parent.parent/'smali-39'/'com'/'kannova'/'app')
c=app/'AirControl.smali'; cb=app/'AirControl$1.smali'; act=app/'MainActivity.smali'
def method(s,name,fn):
    # Header matches the exact method even where overloaded methods exist.
    pat=r'(?m)^\.method (?:[^\n ]+ )*'+re.escape(name)+r'[^\n]*\n[\s\S]*?^\.end method\n'
    m=list(re.finditer(pat,s))
    assert len(m)==1,(name,len(m))
    return s[:m[0].start()]+fn(m[0][0])+s[m[0].end():]
def once(s,old,new):
    assert s.count(old)==1,old
    return s.replace(old,new)
s=c.read_text()
assert '.method startTrusted()V' not in s
s=once(s,'.field private askCamera:Z\n','.field private askCamera:Z\n.field ambient:Z\n.field ambientRetries:I\n')
# stop active input and restore the TV's prior navigation state, without changing preferences.
def stop(m):
    m=once(m,'.registers 5','.registers 6')
    m=once(m,'    .line 167\n', '''    const/4 v4, 0x0
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z
    if-eqz v0, :not_previous_receiver
    iget-boolean v4, p0, Lcom/kannova/app/AirControl;->connected:Z
    :not_previous_receiver
    .line 167
''')
    m=once(m,'''    iput-boolean v1, p0, Lcom/kannova/app/AirControl;->connected:Z
''','''    iput-boolean v1, p0, Lcom/kannova/app/AirControl;->connected:Z
    iput-boolean v1, p0, Lcom/kannova/app/AirControl;->ambient:Z
    if-eqz v4, :skip_restore
    iget-object v2, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v2}, Lcom/kannova/app/AirUi39a;->disconnected(Lcom/kannova/app/MainActivity;)V
    :skip_restore
''')
    return m
s=method(s,'stopLink()',stop)
# close means disconnection (not revocation). AirTrustUi revokes trust before
# the delayed listener check can run; activity pause/finish prevents relisten.
s=method(s,'close()',lambda m:once(m,'    return-void\n','''    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->scheduleTrusted()V
    return-void
'''))
s=method(s,'onResume()',lambda m:once(m,'''    :cond_1b
    return-void''','''    :cond_1b
    const/4 v0, 0x0
    iput v0, p0, Lcom/kannova/app/AirControl;->ambientRetries:I
    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->startTrusted()V
    return-void'''))
s += '''
# Automatic remembered-TV listener, never a QR pairing session. Eligibility is
# rechecked after a delayed retry, including trust deletion and activity pause.
.method private eligibleTrusted()Z
    .registers 3
    const/4 v1, 0x0
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->paused:Z
    if-nez v0, :no
    iget-object v0, p0, Lcom/kannova/app/AirControl;->link:Lcom/kannova/app/AirLink;
    if-nez v0, :no
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->tv:Z
    if-eqz v0, :no
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    iget-boolean v0, v0, Lcom/kannova/app/MainActivity;->privateSession:Z
    if-nez v0, :no
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z
    move-result v0
    if-nez v0, :no
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z
    move-result v0
    if-nez v0, :no
    iget-object v0, p0, Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    const/4 v1, 0x1
    invoke-static {v0, v1}, Lcom/kannova/app/AirLink;->hasTrusted(Landroid/content/Context;Z)Z
    move-result v1
    :no
    return v1
.end method

.method startTrusted()V
    .registers 2
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->eligibleTrusted()Z
    move-result v0
    if-eqz v0, :done
    const/4 v0, 0x1
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->receiver:Z
    iput-boolean v0, p0, Lcom/kannova/app/AirControl;->ambient:Z
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->createLink()Lcom/kannova/app/AirLink;
    move-result-object v0
    invoke-virtual {v0}, Lcom/kannova/app/AirLink;->hostTrusted()V
    :done
    return-void
.end method

.method scheduleTrusted()V
    .registers 6
    invoke-direct {p0}, Lcom/kannova/app/AirControl;->eligibleTrusted()Z
    move-result v0
    if-eqz v0, :done
    iget v0, p0, Lcom/kannova/app/AirControl;->ambientRetries:I
    const/16 v1, 0x5
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I
    move-result v0
    add-int/lit8 v1, v0, 0x1
    iput v1, p0, Lcom/kannova/app/AirControl;->ambientRetries:I
    const/16 v1, 0x5dc
    shl-int/2addr v1, v0
    int-to-long v2, v1
    new-instance v0, Lcom/kannova/app/AirControl$Ambient;
    invoke-direct {v0, p0}, Lcom/kannova/app/AirControl$Ambient;-><init>(Lcom/kannova/app/AirControl;)V
    iget-object v1, p0, Lcom/kannova/app/AirControl;->main:Landroid/os/Handler;
    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :done
    return-void
.end method
'''
c.write_text(s)
# MainActivity only instantiate the listener owner if a real TV with known trust,
# otherwise preserve the lazy initialization behavior.
s=act.read_text()
s=method(s,'onResume()',lambda m:once(m,'''    iget-object v0, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->onResume()V''','''    iget-object v0, p0, Lcom/kannova/app/MainActivity;->air:Lcom/kannova/app/AirControl;
    if-nez v0, :has_air
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->tv:Z
    if-eqz v0, :cond_a
    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z
    if-nez v0, :cond_a
    const/4 v0, 0x1
    invoke-static {p0, v0}, Lcom/kannova/app/AirLink;->hasTrusted(Landroid/content/Context;Z)Z
    move-result v0
    if-eqz v0, :cond_a
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->airControl()Lcom/kannova/app/AirControl;
    move-result-object v0
    :has_air
    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->onResume()V'''))
act.write_text(s)
s=cb.read_text()
def connected(m):
    # reset server retry budget and restore app input visibility/IME on connection.
    old='''    if-eqz v0, :cond_44

    .line 221'''
    new='''    if-eqz v0, :cond_44
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;
    const/4 v1, 0x0
    iput v1, v0, Lcom/kannova/app/AirControl;->ambientRetries:I
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$100(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;
    move-result-object v0
    invoke-static {v0}, Lcom/kannova/app/AirUi39a;->connected(Lcom/kannova/app/MainActivity;)V

    .line 221'''
    m=once(m,old,new)
    # A silent auto-reconnect must not kick user out of an unrelated Main Control.
    m=once(m,'''    .line 222
    iget-object v0''','''    .line 222
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;
    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->ambient:Z
    if-nez v0, :cond_38
    iget-object v0''')
    return m
s=method(s,'onConnected()',connected)
s=method(s,'onClosed(Ljava/lang/String;)',lambda m:''' .method public onClosed(Ljava/lang/String;)V
    .registers 6
    invoke-direct {p0}, Lcom/kannova/app/AirControl$1;->live()Z
    move-result v0
    if-eqz v0, :done
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;
    iget-boolean v1, v0, Lcom/kannova/app/AirControl;->ambient:Z
    iget-boolean v2, v0, Lcom/kannova/app/AirControl;->connected:Z
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$300(Lcom/kannova/app/AirControl;)Lcom/kannova/app/AirPanel;
    move-result-object v3
    invoke-virtual {v3}, Lcom/kannova/app/AirPanel;->visible()Z
    move-result v3
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$400(Lcom/kannova/app/AirControl;)V
    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->scheduleTrusted()V
    # Silent loss of an idle listener should not produce recurrent toasts or dialogs.
    if-eqz v1, :notice
    if-eqz v2, :done
    :notice
    if-eqz v3, :toast
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$300(Lcom/kannova/app/AirControl;)Lcom/kannova/app/AirPanel;
    move-result-object v1
    invoke-virtual {v1, p1}, Lcom/kannova/app/AirPanel;->failed(Ljava/lang/String;)V
    goto :done
    :toast
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$200(Lcom/kannova/app/AirControl;)Z
    move-result v1
    if-nez v1, :done
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$100(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;
    move-result-object v0
    const-string v1, "Air Remote disconnected."
    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V
    :done
    return-void
.end method
'''.lstrip())
cb.write_text(s)
(app/'AirControl$Ambient.smali').write_text(''' .class final Lcom/kannova/app/AirControl$Ambient;
.super Ljava/lang/Object;
.source "AirControl.java"
.implements Ljava/lang/Runnable;
.field private final control:Lcom/kannova/app/AirControl;
.method constructor <init>(Lcom/kannova/app/AirControl;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/kannova/app/AirControl$Ambient;->control:Lcom/kannova/app/AirControl;
    return-void
.end method
.method public run()V
    .registers 2
    iget-object v0, p0, Lcom/kannova/app/AirControl$Ambient;->control:Lcom/kannova/app/AirControl;
    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->startTrusted()V
    return-void
.end method
'''.lstrip())
s=c.read_text()
old="Searching for your TV… Open Air Remote on the TV and keep the code on screen."
assert old in s
c.write_text(s.replace(old,"Searching for your saved TV… Keep Kannova open on the TV."))
print("Ambient lifecycle applied")
