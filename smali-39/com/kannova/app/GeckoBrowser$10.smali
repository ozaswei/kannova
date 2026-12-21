.class Lcom/kannova/app/GeckoBrowser$10;
.super Ljava/lang/Object;
.source "GeckoBrowser.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/GeckoBrowser;->syncFilterRules()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field i:I

.field final synthetic this$0:Lcom/kannova/app/GeckoBrowser;

.field final synthetic val$count:I

.field final synthetic val$data:Ljava/lang/String;

.field final synthetic val$generation:I

.field final synthetic val$target:Lorg/mozilla/geckoview/WebExtension$Port;

.field final synthetic val$targetUrl:Ljava/lang/String;

.field final synthetic val$version:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/kannova/app/GeckoBrowser;Lorg/mozilla/geckoview/WebExtension$Port;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p2, p0, Lcom/kannova/app/GeckoBrowser$10;->val$target:Lorg/mozilla/geckoview/WebExtension$Port;

    iput-object p3, p0, Lcom/kannova/app/GeckoBrowser$10;->val$targetUrl:Ljava/lang/String;

    iput p4, p0, Lcom/kannova/app/GeckoBrowser$10;->val$generation:I

    iput-object p5, p0, Lcom/kannova/app/GeckoBrowser$10;->val$version:Ljava/lang/String;

    iput p6, p0, Lcom/kannova/app/GeckoBrowser$10;->val$count:I

    iput-object p7, p0, Lcom/kannova/app/GeckoBrowser$10;->val$data:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lcom/kannova/app/GeckoBrowser$10;->i:I

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$com-kannova-app-GeckoBrowser$10(ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 195
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget v0, v0, Lcom/kannova/app/GeckoBrowser;->filterGeneration:I

    if-eq p1, v0, :cond_7

    goto :goto_33

    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "synced:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_23

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iput-object p2, p1, Lcom/kannova/app/GeckoBrowser;->syncedNetworkVersion:Ljava/lang/String;

    :cond_23
    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->syncInFlight:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_33

    iget-object p1, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    const-string p2, ""

    iput-object p2, p1, Lcom/kannova/app/GeckoBrowser;->syncInFlight:Ljava/lang/String;

    :cond_33
    :goto_33
    return-void
.end method

.method synthetic lambda$run$1$com-kannova-app-GeckoBrowser$10(I)V
    .registers 3

    .line 197
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->callbacks:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/webkit/ValueCallback;

    if-eqz p1, :cond_15

    const-string v0, "null"

    invoke-interface {p1, v0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    :cond_15
    return-void
.end method

.method public run()V
    .registers 9

    .line 191
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-boolean v0, v0, Lcom/kannova/app/GeckoBrowser;->disposed:Z

    if-nez v0, :cond_e2

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$10;->val$target:Lorg/mozilla/geckoview/WebExtension$Port;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->port:Lorg/mozilla/geckoview/WebExtension$Port;

    if-ne v0, v1, :cond_e2

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$10;->val$targetUrl:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e2

    iget v0, p0, Lcom/kannova/app/GeckoBrowser$10;->val$generation:I

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget v1, v1, Lcom/kannova/app/GeckoBrowser;->filterGeneration:I

    if-ne v0, v1, :cond_e2

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$10;->val$version:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->syncInFlight:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    goto/16 :goto_e2

    .line 193
    :cond_30
    :try_start_30
    iget v0, p0, Lcom/kannova/app/GeckoBrowser$10;->i:I

    iget v1, p0, Lcom/kannova/app/GeckoBrowser$10;->val$count:I
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_34} :catch_d0

    const-string v2, "url"

    if-ge v0, v1, :cond_87

    :try_start_38
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$10;->val$target:Lorg/mozilla/geckoview/WebExtension$Port;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object v3, p0, Lcom/kannova/app/GeckoBrowser$10;->val$targetUrl:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "filterVersion"

    iget-object v3, p0, Lcom/kannova/app/GeckoBrowser$10;->val$version:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "index"

    iget v3, p0, Lcom/kannova/app/GeckoBrowser$10;->i:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "chunk"

    iget-object v3, p0, Lcom/kannova/app/GeckoBrowser$10;->val$data:Ljava/lang/String;

    iget v4, p0, Lcom/kannova/app/GeckoBrowser$10;->i:I

    const v5, 0x1d4c0

    mul-int/2addr v4, v5

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    iget v7, p0, Lcom/kannova/app/GeckoBrowser$10;->i:I

    add-int/lit8 v7, v7, 0x1

    mul-int/2addr v7, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V

    iget v0, p0, Lcom/kannova/app/GeckoBrowser$10;->i:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/kannova/app/GeckoBrowser$10;->i:I

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0xc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 194
    :cond_87
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget v1, v0, Lcom/kannova/app/GeckoBrowser;->serial:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/kannova/app/GeckoBrowser;->serial:I

    .line 195
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->callbacks:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, p0, Lcom/kannova/app/GeckoBrowser$10;->val$generation:I

    iget-object v5, p0, Lcom/kannova/app/GeckoBrowser$10;->val$version:Ljava/lang/String;

    new-instance v6, Lcom/kannova/app/GeckoBrowser$10$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0, v4, v5}, Lcom/kannova/app/GeckoBrowser$10$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/GeckoBrowser$10;ILjava/lang/String;)V

    invoke-interface {v0, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$10;->val$target:Lorg/mozilla/geckoview/WebExtension$Port;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser$10;->val$targetUrl:Ljava/lang/String;

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "filterEnd"

    iget-object v4, p0, Lcom/kannova/app/GeckoBrowser$10;->val$version:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/WebExtension$Port;->postMessage(Lorg/json/JSONObject;)V

    .line 197
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v0, v0, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/kannova/app/GeckoBrowser$10$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v1}, Lcom/kannova/app/GeckoBrowser$10$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/GeckoBrowser$10;I)V

    const-wide/16 v3, 0x2ee0

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_cf
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_cf} :catch_d0

    return-void

    .line 198
    :catch_d0
    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$10;->val$version:Ljava/lang/String;

    iget-object v1, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    iget-object v1, v1, Lcom/kannova/app/GeckoBrowser;->syncInFlight:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e2

    iget-object v0, p0, Lcom/kannova/app/GeckoBrowser$10;->this$0:Lcom/kannova/app/GeckoBrowser;

    const-string v1, ""

    iput-object v1, v0, Lcom/kannova/app/GeckoBrowser;->syncInFlight:Ljava/lang/String;

    :cond_e2
    :goto_e2
    return-void
.end method
