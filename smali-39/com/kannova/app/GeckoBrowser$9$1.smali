.class Lcom/kannova/app/GeckoBrowser$9$1;
.super Ljava/lang/Object;
.source "GeckoBrowser.java"

# interfaces
.implements Lorg/mozilla/geckoview/WebExtension$PortDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/GeckoBrowser$9;->onConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kannova/app/GeckoBrowser$9;


# direct methods
.method constructor <init>(Lcom/kannova/app/GeckoBrowser$9;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 147
    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisconnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .registers 3

    .line 159
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-ne v0, p1, :cond_f

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->resetPort()V

    :cond_f
    return-void
.end method

.method public onPortMessage(Ljava/lang/Object;Lorg/mozilla/geckoview/WebExtension$Port;)V
    .registers 6

    .line 149
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-boolean v0, v0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v0, :cond_115

    instance-of v0, p1, Lorg/json/JSONObject;

    if-nez v0, :cond_e

    goto/16 :goto_115

    :cond_e
    check-cast p1, Lorg/json/JSONObject;

    .line 150
    const-string v0, "ready"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "url"

    if-eqz v0, :cond_7d

    .line 151
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_115

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0, p1}, Lcom/kannova/app/GeckoBrowser;->protectedPage(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_36

    goto/16 :goto_115

    .line 152
    :cond_36
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p2, v0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    iget-object p2, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object p2, p2, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p1, p2, Lcom/kannova/app/GeckoBrowser;->portUrl:Ljava/lang/String;

    :cond_42
    :goto_42
    iget-object p2, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object p2, p2, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p2, p2, Lcom/kannova/app/GeckoBrowser;->queued:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_6e

    iget-object p2, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object p2, p2, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p2, p2, Lcom/kannova/app/GeckoBrowser;->queued:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/json/JSONObject;

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V

    goto :goto_42

    :cond_6e
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->config()V

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->syncFilterRules()V

    return-void

    .line 154
    :cond_7d
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-eq p2, v0, :cond_87

    goto/16 :goto_115

    .line 155
    :cond_87
    const-string v0, "accessDenied418"
    invoke-virtual {p1,v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :normal418
    iget-object v0,p0,Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;
    iget-object v0,v0,Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0,p1}, Lcom/kannova/app/Startup418;->refused(Lcom/kannova/app/GeckoBrowser;Lorg/json/JSONObject;)V
    return-void
    :normal418
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;
    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0,p1}, Lcom/kannova/app/NavGuard39a;->media(Lcom/kannova/app/GeckoBrowser;Lorg/json/JSONObject;)Z
    move-result v0
    if-eqz v0, :nav39_continue
    return-void
    :nav39_continue
    iget-object v0,p0,Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;
    iget-object v0,v0,Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;
    invoke-static {v0,p1}, Lcom/kannova/app/VoicePeer399;->browserReply(Lcom/kannova/app/GeckoBrowser;Lorg/json/JSONObject;)Z
    move-result v0
    if-eqz v0,:voice399_continue
    return-void
    :voice399_continue
    const-string p2, "scalePct"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b8

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b8

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    const/16 v1, 0x64

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    const/16 p2, 0xc8

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 p2, 0x32

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, v0, Lcom/kannova/app/GeckoBrowser;->effectiveZoom:I

    return-void

    .line 156
    :cond_b8
    const-string p2, "editing"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_db

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_db

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, v0, Lcom/kannova/app/GeckoBrowser;->editing:Z

    return-void

    .line 157
    :cond_db
    iget-object p2, p0, Lcom/kannova/app/GeckoBrowser$9$1;->this$1:Lcom/kannova/app/GeckoBrowser$9;

    iget-object p2, p2, Lcom/kannova/app/GeckoBrowser$9;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p2, p2, Lcom/kannova/app/GeckoBrowser;->callbacks:Ljava/util/Map;

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/webkit/ValueCallback;

    if-eqz p2, :cond_115

    const-string v0, "value"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_110

    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne p1, v0, :cond_100

    goto :goto_110

    :cond_100
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_10b

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_112

    :cond_10b
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_112

    :cond_110
    :goto_110
    const-string p1, "null"

    :goto_112
    invoke-interface {p2, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    :cond_115
    :goto_115
    return-void
.end method
