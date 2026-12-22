.class final Lcom/kannova/app/AirEditor39a;
.super Ljava/lang/Object;
.source "AirEditor39a.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kannova/app/AirEditor39a$Phone;,
        Lcom/kannova/app/AirEditor39a$Target;
    }
.end annotation


# static fields
.field private static final LIMIT:I = 0x3e8

.field private static final NUMERIC_SECRET:Ljava/util/regex/Pattern;

.field private static final SECRET:Ljava/util/regex/Pattern;

.field private static final TTL:J = 0xea60L

.field private static final phones:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/kannova/app/AirControl;",
            "Lcom/kannova/app/AirEditor39a$Phone;",
            ">;"
        }
    .end annotation
.end field

.field private static final targets:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/kannova/app/AirControl;",
            "Lcom/kannova/app/AirEditor39a$Target;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    const-string v0, "(?i)(?:[?&#;])[^=&?#;]*(?:token|password|passwd|secret|auth|session|credential|signature|otp|code|key)[^=&?#;]*=|https?://[^/\\s]*@"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/kannova/app/AirEditor39a;->SECRET:Ljava/util/regex/Pattern;

    .line 24
    const-string v0, "(?:[0-9]{4,8}|(?:[0-9][ -]?){13,19})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/kannova/app/AirEditor39a;->NUMERIC_SECRET:Ljava/util/regex/Pattern;

    .line 25
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    .line 26
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/kannova/app/AirEditor39a;->targets:Ljava/util/Map;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0()Ljava/lang/String;
    .registers 1

    .line 43
    invoke-static {}, Lcom/kannova/app/AirEditor39a;->id()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static activity(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;
    .registers 1

    .line 44
    invoke-static {p0}, Lcom/kannova/app/AirControl;->access$100(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;

    move-result-object p0

    return-object p0
.end method

.method private static address(Lcom/kannova/app/MainActivity;)Landroid/widget/EditText;
    .registers 4

    .line 98
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->blocksRemote(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 99
    :cond_8
    iget-object v0, p0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    .line 100
    iget-boolean p0, p0, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-eqz p0, :cond_3e

    if-eqz v0, :cond_3e

    iget-object p0, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    if-eqz p0, :cond_3e

    iget-object p0, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result p0

    if-eqz p0, :cond_3e

    iget-object p0, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    if-nez p0, :cond_21

    goto :goto_3e

    .line 101
    :cond_21
    iget-object p0, v0, Lcom/kannova/app/ControlCenter;->dialog:Landroid/app/Dialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->getCurrentFocus()Landroid/view/View;

    move-result-object p0

    .line 102
    iget-object v2, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    if-ne p0, v2, :cond_3d

    iget-object p0, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_3d

    iget-object p0, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->hasWindowFocus()Z

    move-result p0

    if-eqz p0, :cond_3d

    iget-object v1, v0, Lcom/kannova/app/ControlCenter;->address:Landroid/widget/EditText;

    :cond_3d
    return-object v1

    .line 100
    :cond_3e
    :goto_3e
    return-object v1
.end method

.method static apply(Lcom/kannova/app/AirControl;Landroid/widget/EditText;)V
    .registers 9

    .line 82
    sget-object v0, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/kannova/app/AirEditor39a$Phone;

    .line 83
    if-eqz v0, :cond_af

    iget-object v1, v0, Lcom/kannova/app/AirEditor39a$Phone;->field:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p1, :cond_af

    iget-wide v1, v0, Lcom/kannova/app/AirEditor39a$Phone;->generation:J

    iget-wide v3, v0, Lcom/kannova/app/AirEditor39a$Phone;->expires:J

    invoke-static {p0, v1, v2, v3, v4}, Lcom/kannova/app/AirEditor39a;->current(Lcom/kannova/app/AirControl;JJ)Z

    move-result v1

    if-eqz v1, :cond_af

    iget-object v1, v0, Lcom/kannova/app/AirEditor39a$Phone;->token:Ljava/lang/String;

    if-nez v1, :cond_22

    goto/16 :goto_af

    .line 86
    :cond_22
    iget-object v1, v0, Lcom/kannova/app/AirEditor39a$Phone;->pending:Ljava/lang/String;

    if-eqz v1, :cond_2c

    const-string p0, "Waiting for the TV."

    invoke-static {p1, p0}, Lcom/kannova/app/AirEditor39a;->error(Landroid/widget/EditText;Ljava/lang/String;)V

    return-void

    .line 87
    :cond_2c
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 88
    invoke-static {v1}, Lcom/kannova/app/AirEditor39a;->safe(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_40

    const-string p0, "Sensitive or long text cannot be transferred."

    invoke-static {p1, p0}, Lcom/kannova/app/AirEditor39a;->error(Landroid/widget/EditText;Ljava/lang/String;)V

    return-void

    .line 89
    :cond_40
    invoke-static {}, Lcom/kannova/app/AirEditor39a;->id()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/kannova/app/AirEditor39a$Phone;->pending:Ljava/lang/String;

    .line 91
    :try_start_46
    const-string v2, "editorApply"

    iget-object v3, v0, Lcom/kannova/app/AirEditor39a$Phone;->pending:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/kannova/app/AirEditor39a;->frame(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 92
    const-string v3, "token"

    iget-object v4, v0, Lcom/kannova/app/AirEditor39a$Phone;->token:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "value"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "start"

    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v4

    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "end"

    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v4

    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 93
    invoke-static {p0, v2}, Lcom/kannova/app/AirEditor39a;->send(Lcom/kannova/app/AirControl;Lorg/json/JSONObject;)Z

    move-result v1

    if-eqz v1, :cond_9d

    .line 94
    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->handler(Lcom/kannova/app/AirControl;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, p1}, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Phone;Landroid/widget/EditText;)V

    const-wide/16 v3, 0x1770

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 95
    goto :goto_ae

    .line 93
    :cond_9d
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_a3} :catch_a3

    .line 95
    :catch_a3
    move-exception v0

    sget-object v0, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "Could not send the edit. Reopen Type."

    invoke-static {p1, p0}, Lcom/kannova/app/AirEditor39a;->error(Landroid/widget/EditText;Ljava/lang/String;)V

    .line 96
    :goto_ae
    return-void

    .line 84
    :cond_af
    :goto_af
    const-string p0, "Select an editable field on the TV and reopen Type first."

    invoke-static {p1, p0}, Lcom/kannova/app/AirEditor39a;->error(Landroid/widget/EditText;Ljava/lang/String;)V

    return-void
.end method

.method static begin(Lcom/kannova/app/AirControl;Landroid/widget/EditText;)V
    .registers 7

    .line 71
    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->clear(Lcom/kannova/app/AirControl;)V

    .line 72
    new-instance v0, Lcom/kannova/app/AirEditor39a$Phone;

    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->generation(Lcom/kannova/app/AirControl;)J

    move-result-wide v1

    invoke-direct {v0, p1, v1, v2}, Lcom/kannova/app/AirEditor39a$Phone;-><init>(Landroid/widget/EditText;J)V

    sget-object v1, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    iget-wide v1, v0, Lcom/kannova/app/AirEditor39a$Phone;->generation:J

    iget-wide v3, v0, Lcom/kannova/app/AirEditor39a$Phone;->expires:J

    invoke-static {p0, v1, v2, v3, v4}, Lcom/kannova/app/AirEditor39a;->current(Lcom/kannova/app/AirControl;JJ)Z

    move-result v1

    if-eqz v1, :cond_4d

    iget-boolean v1, p0, Lcom/kannova/app/AirControl;->receiver:Z

    if-nez v1, :cond_4d

    const-string v1, "editorRead"

    iget-object v2, v0, Lcom/kannova/app/AirEditor39a$Phone;->request:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/kannova/app/AirEditor39a;->frame(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/kannova/app/AirEditor39a;->send(Lcom/kannova/app/AirControl;Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_2e

    goto :goto_4d

    .line 76
    :cond_2e
    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->handler(Lcom/kannova/app/AirControl;)Landroid/os/Handler;

    move-result-object p1

    new-instance v1, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, v0}, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda6;-><init>(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Phone;)V

    .line 78
    nop

    .line 76
    const-wide/16 v2, 0x1770

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 79
    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->handler(Lcom/kannova/app/AirControl;)Landroid/os/Handler;

    move-result-object p1

    new-instance v1, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, v0}, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda7;-><init>(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Phone;)V

    const-wide/32 v2, 0xeac4

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 80
    return-void

    .line 74
    :cond_4d
    :goto_4d
    const-string v0, "Select a field on the receiver and connect using Wi-Fi. You can still send a URL."

    invoke-static {p1, v0}, Lcom/kannova/app/AirEditor39a;->error(Landroid/widget/EditText;Ljava/lang/String;)V

    sget-object p1, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static clear(Lcom/kannova/app/AirControl;)V
    .registers 2

    .line 69
    sget-object v0, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/kannova/app/AirEditor39a;->targets:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static current(Lcom/kannova/app/AirControl;JJ)Z
    .registers 7

    .line 48
    iget-boolean v0, p0, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_22

    invoke-virtual {p0}, Lcom/kannova/app/AirControl;->hid()Z

    move-result v0

    if-nez v0, :cond_22

    invoke-static {p0}, Lcom/kannova/app/AirControl;->access$200(Lcom/kannova/app/AirControl;)Z

    move-result v0

    if-nez v0, :cond_22

    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->generation(Lcom/kannova/app/AirControl;)J

    move-result-wide v0

    cmp-long p0, v0, p1

    if-nez p0, :cond_22

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    cmp-long p0, p0, p3

    if-gtz p0, :cond_22

    const/4 p0, 0x1

    return p0

    :cond_22
    const/4 p0, 0x0

    return p0
.end method

.method private static error(Landroid/widget/EditText;Ljava/lang/String;)V
    .registers 3

    .line 68
    if-eqz p0, :cond_b

    invoke-virtual {p0}, Landroid/widget/EditText;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    :cond_b
    return-void
.end method

.method private static frame(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 4

    .line 64
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 65
    :try_start_5
    const-string v1, "op"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "request"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_11

    :catch_10
    move-exception p0

    .line 66
    :goto_11
    return-object v0
.end method

.method private static generation(Lcom/kannova/app/AirControl;)J
    .registers 3

    .line 45
    invoke-static {p0}, Lcom/kannova/app/AirControl;->access$000(Lcom/kannova/app/AirControl;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static handler(Lcom/kannova/app/AirControl;)Landroid/os/Handler;
    .registers 1

    .line 46
    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->activity(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;

    move-result-object p0

    iget-object p0, p0, Lcom/kannova/app/MainActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private static id()Ljava/lang/String;
    .registers 1

    .line 43
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$0(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Phone;)V
    .registers 3

    .line 77
    sget-object v0, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_1e

    iget-object v0, p1, Lcom/kannova/app/AirEditor39a$Phone;->token:Ljava/lang/String;

    if-nez v0, :cond_1e

    sget-object v0, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p1, Lcom/kannova/app/AirEditor39a$Phone;->field:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/EditText;

    const-string p1, "No editable field received. Select a field on the TV and reopen Type."

    invoke-static {p0, p1}, Lcom/kannova/app/AirEditor39a;->error(Landroid/widget/EditText;Ljava/lang/String;)V

    .line 78
    :cond_1e
    return-void
.end method

.method static synthetic lambda$1(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Phone;)V
    .registers 3

    .line 79
    sget-object v0, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_d

    sget-object p1, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d
    return-void
.end method

.method static synthetic lambda$2(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Phone;Landroid/widget/EditText;)V
    .registers 4

    .line 94
    sget-object v0, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_16

    iget-object p1, p1, Lcom/kannova/app/AirEditor39a$Phone;->pending:Ljava/lang/String;

    if-eqz p1, :cond_16

    sget-object p1, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "TV did not acknowledge the edit. Reopen Type to check."

    invoke-static {p2, p0}, Lcom/kannova/app/AirEditor39a;->error(Landroid/widget/EditText;Ljava/lang/String;)V

    :cond_16
    return-void
.end method

.method static synthetic lambda$3(Landroid/webkit/ValueCallback;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 113
    invoke-virtual {p1}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_11

    :cond_f
    const-string p3, "null"

    :goto_11
    invoke-interface {p0, p3}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$4(Lcom/kannova/app/GeckoBrowser;I)V
    .registers 2

    .line 114
    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->callbacks:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/webkit/ValueCallback;

    if-eqz p0, :cond_13

    const-string p1, "null"

    invoke-interface {p0, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    :cond_13
    return-void
.end method

.method static synthetic lambda$5(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;)V
    .registers 3

    .line 136
    sget-object v0, Lcom/kannova/app/AirEditor39a;->targets:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_d

    sget-object p1, Lcom/kannova/app/AirEditor39a;->targets:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d
    return-void
.end method

.method static synthetic lambda$6(Lcom/kannova/app/MainActivity;Lcom/kannova/app/AirEditor39a$Target;Lcom/kannova/app/AirControl;Ljava/lang/String;)V
    .registers 8

    .line 148
    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->webAllowed(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_55

    iget-object v0, p1, Lcom/kannova/app/AirEditor39a$Target;->url:Ljava/lang/String;

    iget-object p0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    goto :goto_55

    .line 150
    :cond_15
    :try_start_15
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p3, "token"

    invoke-virtual {p0, p3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p1, Lcom/kannova/app/AirEditor39a$Target;->webToken:Ljava/lang/String;

    .line 151
    iget-object p3, p1, Lcom/kannova/app/AirEditor39a$Target;->webToken:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_4a

    iget-object p3, p1, Lcom/kannova/app/AirEditor39a$Target;->webToken:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    const/16 v0, 0x80

    if-gt p3, v0, :cond_4a

    .line 152
    const-string p3, "value"

    invoke-virtual {p0, p3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "start"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    const-string v3, "end"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p2, p1, p3, v0, p0}, Lcom/kannova/app/AirEditor39a;->readResult(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;Ljava/lang/String;II)V

    .line 153
    goto :goto_54

    .line 151
    :cond_4a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_50} :catch_50

    .line 153
    :catch_50
    move-exception p0

    invoke-static {p2, p1, v1, v2, v2}, Lcom/kannova/app/AirEditor39a;->readResult(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;Ljava/lang/String;II)V

    .line 154
    :goto_54
    return-void

    .line 148
    :cond_55
    :goto_55
    invoke-static {p2, p1, v1, v2, v2}, Lcom/kannova/app/AirEditor39a;->readResult(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;Ljava/lang/String;II)V

    return-void
.end method

.method static synthetic lambda$7(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 171
    iget-wide v0, p1, Lcom/kannova/app/AirEditor39a$Target;->generation:J

    iget-wide v2, p1, Lcom/kannova/app/AirEditor39a$Target;->expires:J

    invoke-static {p0, v0, v1, v2, v3}, Lcom/kannova/app/AirEditor39a;->current(Lcom/kannova/app/AirControl;JJ)Z

    move-result p1

    if-eqz p1, :cond_13

    const-string p1, "true"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p0, p2, p1}, Lcom/kannova/app/AirEditor39a;->result(Lcom/kannova/app/AirControl;Ljava/lang/String;Z)V

    :cond_13
    return-void
.end method

.method private static read(Lcom/kannova/app/AirControl;Ljava/lang/String;)V
    .registers 9

    .line 134
    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->activity(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    .line 135
    new-instance v1, Lcom/kannova/app/AirEditor39a$Target;

    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->generation(Lcom/kannova/app/AirControl;)J

    move-result-wide v2

    invoke-direct {v1, v2, v3, p1}, Lcom/kannova/app/AirEditor39a$Target;-><init>(JLjava/lang/String;)V

    sget-object p1, Lcom/kannova/app/AirEditor39a;->targets:Ljava/util/Map;

    invoke-interface {p1, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->handler(Lcom/kannova/app/AirControl;)Landroid/os/Handler;

    move-result-object p1

    new-instance v2, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v1}, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;)V

    const-wide/32 v3, 0xeac4

    invoke-virtual {p1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 137
    iget-boolean p1, v0, Lcom/kannova/app/MainActivity;->privateSession:Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez p1, :cond_86

    iget-boolean p1, v0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-eqz p1, :cond_2c

    goto :goto_86

    .line 138
    :cond_2c
    invoke-static {v0}, Lcom/kannova/app/AirEditor39a;->address(Lcom/kannova/app/MainActivity;)Landroid/widget/EditText;

    move-result-object p1

    .line 139
    if-eqz p1, :cond_59

    .line 140
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, v1, Lcom/kannova/app/AirEditor39a$Target;->address:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/kannova/app/AirEditor39a$Target;->original:Ljava/lang/String;

    .line 141
    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v0

    iput v0, v1, Lcom/kannova/app/AirEditor39a$Target;->start:I

    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result p1

    iput p1, v1, Lcom/kannova/app/AirEditor39a$Target;->end:I

    .line 142
    iget-object p1, v1, Lcom/kannova/app/AirEditor39a$Target;->original:Ljava/lang/String;

    iget v0, v1, Lcom/kannova/app/AirEditor39a$Target;->start:I

    iget v2, v1, Lcom/kannova/app/AirEditor39a$Target;->end:I

    invoke-static {p0, v1, p1, v0, v2}, Lcom/kannova/app/AirEditor39a;->readResult(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;Ljava/lang/String;II)V

    return-void

    .line 144
    :cond_59
    invoke-static {v0}, Lcom/kannova/app/AirEditor39a;->webAllowed(Lcom/kannova/app/MainActivity;)Z

    move-result p1

    if-nez p1, :cond_63

    invoke-static {p0, v1, v2, v3, v3}, Lcom/kannova/app/AirEditor39a;->readResult(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;Ljava/lang/String;II)V

    return-void

    .line 145
    :cond_63
    iget-object p1, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object p1, p1, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    iput-object p1, v1, Lcom/kannova/app/AirEditor39a$Target;->url:Ljava/lang/String;

    .line 147
    :try_start_69
    iget-object p1, v0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "nav"

    const-string v6, "readEditor"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    new-instance v5, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda3;

    invoke-direct {v5, v0, v1, p0}, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda3;-><init>(Lcom/kannova/app/MainActivity;Lcom/kannova/app/AirEditor39a$Target;Lcom/kannova/app/AirControl;)V

    invoke-static {p1, v4, v5}, Lcom/kannova/app/AirEditor39a;->webRequest(Lcom/kannova/app/GeckoBrowser;Lorg/json/JSONObject;Landroid/webkit/ValueCallback;)V
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_80} :catch_81

    .line 155
    goto :goto_85

    :catch_81
    move-exception p1

    invoke-static {p0, v1, v2, v3, v3}, Lcom/kannova/app/AirEditor39a;->readResult(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;Ljava/lang/String;II)V

    .line 156
    :goto_85
    return-void

    .line 137
    :cond_86
    :goto_86
    invoke-static {p0, v1, v2, v3, v3}, Lcom/kannova/app/AirEditor39a;->readResult(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;Ljava/lang/String;II)V

    return-void
.end method

.method private static readResult(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;Ljava/lang/String;II)V
    .registers 9

    .line 123
    sget-object v0, Lcom/kannova/app/AirEditor39a;->targets:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_7b

    iget-wide v0, p1, Lcom/kannova/app/AirEditor39a$Target;->generation:J

    iget-wide v2, p1, Lcom/kannova/app/AirEditor39a$Target;->expires:J

    invoke-static {p0, v0, v1, v2, v3}, Lcom/kannova/app/AirEditor39a;->current(Lcom/kannova/app/AirControl;JJ)Z

    move-result v0

    if-eqz v0, :cond_7b

    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->activity(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->blocksRemote(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_7b

    .line 124
    :cond_1d
    const-string v0, "editorResult"

    iget-object v1, p1, Lcom/kannova/app/AirEditor39a$Target;->request:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/kannova/app/AirEditor39a;->frame(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 126
    :try_start_25
    invoke-static {p2}, Lcom/kannova/app/AirEditor39a;->safe(Ljava/lang/String;)Z

    move-result v1

    .line 127
    const-string v2, "ok"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 128
    if-eqz v1, :cond_63

    const-string v1, "token"

    iget-object p1, p1, Lcom/kannova/app/AirEditor39a$Target;->token:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "value"

    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "start"

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 v2, 0x0

    invoke-static {v2, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-virtual {p1, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    const-string p3, "end"

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-static {p4, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p1, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_68

    .line 129
    :cond_63
    sget-object p1, Lcom/kannova/app/AirEditor39a;->targets:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    :goto_68
    invoke-static {p0, v0}, Lcom/kannova/app/AirEditor39a;->send(Lcom/kannova/app/AirControl;Lorg/json/JSONObject;)Z

    move-result p1

    if-nez p1, :cond_7a

    sget-object p1, Lcom/kannova/app/AirEditor39a;->targets:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_73
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_73} :catch_74

    .line 131
    goto :goto_7a

    :catch_74
    move-exception p1

    sget-object p1, Lcom/kannova/app/AirEditor39a;->targets:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    :cond_7a
    :goto_7a
    return-void

    .line 123
    :cond_7b
    :goto_7b
    return-void
.end method

.method static receive(Lcom/kannova/app/AirControl;Ljava/lang/String;)Z
    .registers 12

    .line 176
    const/4 v0, 0x0

    if-eqz p1, :cond_142

    const-string v1, "{\"op\":\"editor"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    goto/16 :goto_142

    .line 178
    :cond_d
    const/4 v1, 0x1

    :try_start_e
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "op"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v3, "request"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 179
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x24

    if-ne v4, v5, :cond_13e

    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->generation(Lcom/kannova/app/AirControl;)J

    move-result-wide v6

    const-wide v8, 0x7fffffffffffffffL

    invoke-static {p0, v6, v7, v8, v9}, Lcom/kannova/app/AirEditor39a;->current(Lcom/kannova/app/AirControl;JJ)Z

    move-result v4

    if-nez v4, :cond_38

    goto/16 :goto_13e

    .line 180
    :cond_38
    iget-boolean v4, p0, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz v4, :cond_64

    .line 181
    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->activity(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/kannova/app/LegacyDialogs;->blocksRemote(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_4c

    sget-object p1, Lcom/kannova/app/AirEditor39a;->targets:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return v1

    .line 182
    :cond_4c
    const-string v0, "editorRead"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    invoke-static {p0, v3}, Lcom/kannova/app/AirEditor39a;->read(Lcom/kannova/app/AirControl;Ljava/lang/String;)V

    goto :goto_63

    .line 183
    :cond_58
    const-string v0, "editorApply"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_63

    invoke-static {p0, v2, v3}, Lcom/kannova/app/AirEditor39a;->replace(Lcom/kannova/app/AirControl;Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 184
    :cond_63
    :goto_63
    return v1

    .line 186
    :cond_64
    sget-object v4, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {v4, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/kannova/app/AirEditor39a$Phone;

    .line 187
    if-eqz v4, :cond_13d

    iget-wide v6, v4, Lcom/kannova/app/AirEditor39a$Phone;->generation:J

    iget-wide v8, v4, Lcom/kannova/app/AirEditor39a$Phone;->expires:J

    invoke-static {p0, v6, v7, v8, v9}, Lcom/kannova/app/AirEditor39a;->current(Lcom/kannova/app/AirControl;JJ)Z

    move-result v6

    if-nez v6, :cond_7a

    goto/16 :goto_13d

    .line 188
    :cond_7a
    iget-object v6, v4, Lcom/kannova/app/AirEditor39a$Phone;->field:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/EditText;

    .line 189
    if-eqz v6, :cond_137

    invoke-virtual {v6}, Landroid/widget/EditText;->isAttachedToWindow()Z

    move-result v7

    if-nez v7, :cond_8c

    goto/16 :goto_137

    .line 190
    :cond_8c
    const-string v7, "editorResult"

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_92} :catch_13f

    const-string v8, "ok"

    const/4 v9, 0x0

    if-eqz v7, :cond_104

    :try_start_97
    iget-object v7, v4, Lcom/kannova/app/AirEditor39a$Phone;->request:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_104

    .line 191
    const-string p1, "value"

    invoke-virtual {v2, p1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v3, "token"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 192
    iget-object v7, v4, Lcom/kannova/app/AirEditor39a$Phone;->token:Ljava/lang/String;

    if-eqz v7, :cond_b0

    return v1

    .line 193
    :cond_b0
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_f9

    invoke-static {p1}, Lcom/kannova/app/AirEditor39a;->safe(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_f9

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v5, :cond_f9

    invoke-virtual {v6}, Landroid/widget/EditText;->length()I

    move-result v5

    if-eqz v5, :cond_c9

    goto :goto_f9

    .line 194
    :cond_c9
    iput-object v3, v4, Lcom/kannova/app/AirEditor39a$Phone;->token:Ljava/lang/String;

    invoke-virtual {v6, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 195
    const-string p0, "start"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v6}, Landroid/widget/EditText;->length()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const-string p1, "end"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v6}, Landroid/widget/EditText;->length()I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v6, p0, p1}, Landroid/widget/EditText;->setSelection(II)V

    .line 196
    invoke-virtual {v6, v9}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    goto :goto_136

    .line 193
    :cond_f9
    :goto_f9
    sget-object p1, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "No safe selected field, or typing has already started. Reopen Type."

    invoke-static {v6, p0}, Lcom/kannova/app/AirEditor39a;->error(Landroid/widget/EditText;Ljava/lang/String;)V

    return v1

    .line 197
    :cond_104
    const-string v5, "editorAck"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_136

    iget-object p1, v4, Lcom/kannova/app/AirEditor39a$Phone;->pending:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_136

    .line 198
    sget-object p1, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_130

    invoke-virtual {v6, v9}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    invoke-virtual {v6}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "Text updated on TV"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_141

    .line 200
    :cond_130
    const-string p0, "The selected TV field changed. Reopen Type before editing."

    invoke-static {v6, p0}, Lcom/kannova/app/AirEditor39a;->error(Landroid/widget/EditText;Ljava/lang/String;)V

    goto :goto_140

    .line 197
    :cond_136
    :goto_136
    goto :goto_141

    .line 189
    :cond_137
    :goto_137
    sget-object p1, Lcom/kannova/app/AirEditor39a;->phones:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_13c
    .catch Ljava/lang/Exception; {:try_start_97 .. :try_end_13c} :catch_13f

    return v1

    .line 187
    :cond_13d
    :goto_13d
    return v1

    .line 179
    :cond_13e
    :goto_13e
    return v1

    .line 202
    :catch_13f
    move-exception p0

    :goto_140
    nop

    .line 203
    :goto_141
    return v1

    .line 176
    :cond_142
    :goto_142
    return v0
.end method

.method private static replace(Lcom/kannova/app/AirControl;Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 15

    .line 158
    sget-object v0, Lcom/kannova/app/AirEditor39a;->targets:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/kannova/app/AirEditor39a$Target;

    invoke-static {p0}, Lcom/kannova/app/AirEditor39a;->activity(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;

    move-result-object v1

    .line 159
    const/4 v2, 0x0

    const-string v3, "value"

    invoke-virtual {p1, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 160
    const/4 v4, 0x0

    if-eqz v0, :cond_110

    iget-wide v5, v0, Lcom/kannova/app/AirEditor39a$Target;->generation:J

    iget-wide v7, v0, Lcom/kannova/app/AirEditor39a$Target;->expires:J

    invoke-static {p0, v5, v6, v7, v8}, Lcom/kannova/app/AirEditor39a;->current(Lcom/kannova/app/AirControl;JJ)Z

    move-result v5

    if-eqz v5, :cond_110

    iget-object v5, v0, Lcom/kannova/app/AirEditor39a$Target;->token:Ljava/lang/String;

    const-string v6, "token"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_110

    invoke-static {v2}, Lcom/kannova/app/AirEditor39a;->safe(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_110

    iget-boolean v5, v1, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v5, :cond_110

    iget-boolean v5, v1, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-eqz v5, :cond_3e

    goto/16 :goto_110

    .line 161
    :cond_3e
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    const-string v7, "start"

    invoke-virtual {p1, v7, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    invoke-static {v5, v8}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 162
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    const-string v9, "end"

    invoke-virtual {p1, v9, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    invoke-static {p1, v8}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 163
    iget-object v8, v0, Lcom/kannova/app/AirEditor39a$Target;->address:Ljava/lang/ref/WeakReference;

    if-eqz v8, :cond_be

    .line 164
    iget-object v3, v0, Lcom/kannova/app/AirEditor39a$Target;->address:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    .line 165
    if-eqz v3, :cond_ba

    invoke-static {v1}, Lcom/kannova/app/AirEditor39a;->address(Lcom/kannova/app/MainActivity;)Landroid/widget/EditText;

    move-result-object v1

    if-ne v1, v3, :cond_ba

    iget-object v1, v0, Lcom/kannova/app/AirEditor39a$Target;->original:Ljava/lang/String;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ba

    invoke-virtual {v3}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v1

    iget v6, v0, Lcom/kannova/app/AirEditor39a$Target;->start:I

    if-ne v1, v6, :cond_ba

    invoke-virtual {v3}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v1

    iget v0, v0, Lcom/kannova/app/AirEditor39a$Target;->end:I

    if-eq v1, v0, :cond_9f

    goto :goto_ba

    .line 166
    :cond_9f
    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3}, Landroid/widget/EditText;->length()I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v3}, Landroid/widget/EditText;->length()I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {v3, v0, p1}, Landroid/widget/EditText;->setSelection(II)V

    const/4 p1, 0x1

    invoke-static {p0, p2, p1}, Lcom/kannova/app/AirEditor39a;->result(Lcom/kannova/app/AirControl;Ljava/lang/String;Z)V

    return-void

    .line 165
    :cond_ba
    :goto_ba
    invoke-static {p0, p2, v4}, Lcom/kannova/app/AirEditor39a;->result(Lcom/kannova/app/AirControl;Ljava/lang/String;Z)V

    return-void

    .line 168
    :cond_be
    iget-object v8, v0, Lcom/kannova/app/AirEditor39a$Target;->webToken:Ljava/lang/String;

    if-eqz v8, :cond_10c

    invoke-static {v1}, Lcom/kannova/app/AirEditor39a;->webAllowed(Lcom/kannova/app/MainActivity;)Z

    move-result v8

    if-eqz v8, :cond_10c

    iget-object v8, v0, Lcom/kannova/app/AirEditor39a$Target;->url:Ljava/lang/String;

    iget-object v10, v1, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    iget-object v10, v10, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_d5

    goto :goto_10c

    .line 170
    :cond_d5
    :try_start_d5
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    const-string v10, "nav"

    const-string v11, "applyEditor"

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v8

    iget-object v10, v0, Lcom/kannova/app/AirEditor39a$Target;->webToken:Ljava/lang/String;

    invoke-virtual {v8, v6, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v6, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v5, p1}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v2, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v5, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v2, v9, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    .line 171
    iget-object v1, v1, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    new-instance v2, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0, p2}, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Target;Ljava/lang/String;)V

    invoke-static {v1, p1, v2}, Lcom/kannova/app/AirEditor39a;->webRequest(Lcom/kannova/app/GeckoBrowser;Lorg/json/JSONObject;Landroid/webkit/ValueCallback;)V
    :try_end_106
    .catch Ljava/lang/Exception; {:try_start_d5 .. :try_end_106} :catch_107

    .line 172
    goto :goto_10b

    :catch_107
    move-exception p1

    invoke-static {p0, p2, v4}, Lcom/kannova/app/AirEditor39a;->result(Lcom/kannova/app/AirControl;Ljava/lang/String;Z)V

    .line 173
    :goto_10b
    return-void

    .line 168
    :cond_10c
    :goto_10c
    invoke-static {p0, p2, v4}, Lcom/kannova/app/AirEditor39a;->result(Lcom/kannova/app/AirControl;Ljava/lang/String;Z)V

    return-void

    .line 160
    :cond_110
    :goto_110
    invoke-static {p0, p2, v4}, Lcom/kannova/app/AirEditor39a;->result(Lcom/kannova/app/AirControl;Ljava/lang/String;Z)V

    return-void
.end method

.method private static result(Lcom/kannova/app/AirControl;Ljava/lang/String;Z)V
    .registers 4

    .line 119
    const-string v0, "editorAck"

    invoke-static {v0, p1}, Lcom/kannova/app/AirEditor39a;->frame(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 120
    :try_start_6
    const-string v0, "ok"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-static {p0, p1}, Lcom/kannova/app/AirEditor39a;->send(Lcom/kannova/app/AirControl;Lorg/json/JSONObject;)Z
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_e} :catch_f

    goto :goto_10

    :catch_f
    move-exception p0

    .line 121
    :goto_10
    return-void
.end method

.method private static safe(Ljava/lang/String;)Z
    .registers 5

    .line 51
    const/4 v0, 0x0

    if-eqz p0, :cond_4e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x3e8

    if-gt v1, v2, :cond_4e

    sget-object v1, Lcom/kannova/app/AirEditor39a;->NUMERIC_SECRET:Ljava/util/regex/Pattern;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_4e

    .line 52
    :cond_1c
    nop

    .line 53
    move v1, v0

    :goto_1e
    const/4 v2, 0x3

    if-lt v1, v2, :cond_22

    goto :goto_41

    .line 54
    :cond_22
    sget-object v2, Lcom/kannova/app/AirEditor39a;->SECRET:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_2f

    return v0

    .line 55
    :cond_2f
    :try_start_2f
    const-string v2, "UTF-8"

    invoke-static {p0, v2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_39} :catch_40

    if-eqz v3, :cond_3c

    goto :goto_41

    .line 53
    :cond_3c
    add-int/lit8 v1, v1, 0x1

    move-object p0, v2

    goto :goto_1e

    .line 56
    :catch_40
    move-exception v0

    .line 58
    :goto_41
    sget-object v0, Lcom/kannova/app/AirEditor39a;->SECRET:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 51
    :cond_4e
    :goto_4e
    return v0
.end method

.method private static send(Lcom/kannova/app/AirControl;Lorg/json/JSONObject;)Z
    .registers 4

    .line 61
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v0, v0

    const/16 v1, 0x2000

    if-gt v0, v1, :cond_17

    invoke-virtual {p0, p1}, Lcom/kannova/app/AirControl;->sendEditorFrame(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_17

    const/4 p0, 0x1

    return p0

    :cond_17
    const/4 p0, 0x0

    return p0
.end method

.method private static webAllowed(Lcom/kannova/app/MainActivity;)Z
    .registers 2

    .line 105
    invoke-static {p0}, Lcom/kannova/app/LegacyDialogs;->blocksRemote(Lcom/kannova/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_2e

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->inMenu:Z

    if-nez v0, :cond_2e

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->privateSession:Z

    if-nez v0, :cond_2e

    iget-boolean v0, p0, Lcom/kannova/app/MainActivity;->launchInProgress:Z

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    if-eqz v0, :cond_2e

    iget-object v0, p0, Lcom/kannova/app/MainActivity;->web:Lcom/kannova/app/GeckoBrowser;

    invoke-virtual {v0}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 106
    invoke-virtual {p0}, Lcom/kannova/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->hasWindowFocus()Z

    move-result p0

    if-eqz p0, :cond_2e

    .line 105
    const/4 p0, 0x1

    return p0

    :cond_2e
    const/4 p0, 0x0

    return p0
.end method

.method private static webRequest(Lcom/kannova/app/GeckoBrowser;Lorg/json/JSONObject;Landroid/webkit/ValueCallback;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/kannova/app/GeckoBrowser;",
            "Lorg/json/JSONObject;",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 109
    invoke-virtual {p0}, Lcom/kannova/app/GeckoBrowser;->navReady()Z

    move-result v0

    const-string v1, "null"

    if-nez v0, :cond_c

    invoke-interface {p2, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    return-void

    .line 110
    :cond_c
    iget v0, p0, Lcom/kannova/app/GeckoBrowser;->serial:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/kannova/app/GeckoBrowser;->serial:I

    iget-object v2, p0, Lcom/kannova/app/GeckoBrowser;->url:Ljava/lang/String;

    .line 112
    :try_start_14
    const-string v3, "id"

    invoke-virtual {p1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "url"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 113
    iget-object v3, p0, Lcom/kannova/app/GeckoBrowser;->callbacks:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda4;

    invoke-direct {v5, p2, p0, v2}, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda4;-><init>(Landroid/webkit/ValueCallback;Lcom/kannova/app/GeckoBrowser;Ljava/lang/String;)V

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    iget-object v2, p0, Lcom/kannova/app/GeckoBrowser;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, v0}, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda5;-><init>(Lcom/kannova/app/GeckoBrowser;I)V

    const-wide/16 v4, 0x1194

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 115
    invoke-virtual {p0, p1}, Lcom/kannova/app/GeckoBrowser;->send(Lorg/json/JSONObject;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_3c} :catch_3d

    .line 116
    goto :goto_4a

    :catch_3d
    move-exception p1

    iget-object p0, p0, Lcom/kannova/app/GeckoBrowser;->callbacks:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {p2, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 117
    :goto_4a
    return-void
.end method
