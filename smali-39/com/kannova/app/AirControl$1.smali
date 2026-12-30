.class Lcom/kannova/app/AirControl$1;
.super Ljava/lang/Object;
.source "AirControl.java"

# interfaces
.implements Lcom/kannova/app/AirLinkProtocol$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kannova/app/AirControl;->createLink()Lcom/kannova/app/AirLink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kannova/app/AirControl;

.field final synthetic val$epoch:J


# direct methods
.method constructor <init>(Lcom/kannova/app/AirControl;J)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 184
    iput-object p1, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    iput-wide p2, p0, Lcom/kannova/app/AirControl$1;->val$epoch:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private live()Z
    .registers 5

    .line 185
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->generation:J
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$000(Lcom/kannova/app/AirControl;)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/kannova/app/AirControl$1;->val$epoch:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_26

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$100(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$100(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/kannova/app/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_26

    const/4 v0, 0x1

    return v0

    :cond_26
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method synthetic lambda$onCode$0$com-kannova-app-AirControl$1(Landroid/graphics/Bitmap;)V
    .registers 3

    .line 198
    invoke-direct {p0}, Lcom/kannova/app/AirControl$1;->live()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->connected:Z

    if-nez v0, :cond_20

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    iget-object v0, v0, Lcom/kannova/app/AirControl;->phone:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$300(Lcom/kannova/app/AirControl;)Lcom/kannova/app/AirPanel;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirPanel;->qr(Landroid/graphics/Bitmap;)V

    return-void

    .line 199
    :cond_20
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    return-void
.end method

.method synthetic lambda$onCode$1$com-kannova-app-AirControl$1()V
    .registers 3

    .line 203
    invoke-direct {p0}, Lcom/kannova/app/AirControl$1;->live()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # invokes: Lcom/kannova/app/AirControl;->stopLink()V
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$400(Lcom/kannova/app/AirControl;)V

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$300(Lcom/kannova/app/AirControl;)Lcom/kannova/app/AirPanel;

    move-result-object v0

    const-string v1, "Couldn\'t draw a pairing code."

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirPanel;->failed(Ljava/lang/String;)V

    :cond_16
    return-void
.end method

.method synthetic lambda$onCode$2$com-kannova-app-AirControl$1(Ljava/lang/String;)V
    .registers 10

    .line 191
    :try_start_0
    new-instance v0, Lcom/google/zxing/MultiFormatWriter;

    invoke-direct {v0}, Lcom/google/zxing/MultiFormatWriter;-><init>()V

    sget-object v1, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;

    const/16 v2, 0x1e0

    invoke-virtual {v0, p1, v1, v2, v2}, Lcom/google/zxing/MultiFormatWriter;->encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;II)Lcom/google/zxing/common/BitMatrix;

    move-result-object p1

    .line 192
    invoke-virtual {p1}, Lcom/google/zxing/common/BitMatrix;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Lcom/google/zxing/common/BitMatrix;->getHeight()I

    move-result v1

    mul-int v2, v0, v1

    .line 193
    new-array v2, v2, [I

    const/4 v3, 0x0

    move v4, v3

    :goto_1b
    if-ge v4, v1, :cond_35

    move v5, v3

    :goto_1e
    if-ge v5, v0, :cond_32

    mul-int v6, v4, v0

    add-int/2addr v6, v5

    .line 195
    invoke-virtual {p1, v5, v4}, Lcom/google/zxing/common/BitMatrix;->get(II)Z

    move-result v7

    if-eqz v7, :cond_2c

    const/high16 v7, -0x1000000

    goto :goto_2d

    :cond_2c
    const/4 v7, -0x1

    :goto_2d
    aput v7, v2, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_1e

    :cond_32
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    .line 196
    :cond_35
    sget-object p1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v0, v1, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 197
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->main:Landroid/os/Handler;
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$500(Lcom/kannova/app/AirControl;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/kannova/app/AirControl$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/AirControl$1$$ExternalSyntheticLambda1;-><init>(Lcom/kannova/app/AirControl$1;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_49} :catch_4a

    return-void

    .line 202
    :catch_4a
    iget-object p1, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->main:Landroid/os/Handler;
    invoke-static {p1}, Lcom/kannova/app/AirControl;->access$500(Lcom/kannova/app/AirControl;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/kannova/app/AirControl$1$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/kannova/app/AirControl$1$$ExternalSyntheticLambda2;-><init>(Lcom/kannova/app/AirControl$1;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onClosed(Ljava/lang/String;)V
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

.method public onCode(Ljava/lang/String;)V
    .registers 4

    .line 188
    invoke-direct {p0}, Lcom/kannova/app/AirControl$1;->live()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 189
    :cond_7
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;
    iput-object p1, v0, Lcom/kannova/app/AirControl;->ticket419:Ljava/lang/String;
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/kannova/app/AirControl$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/kannova/app/AirControl$1$$ExternalSyntheticLambda0;-><init>(Lcom/kannova/app/AirControl$1;Ljava/lang/String;)V

    const-string p1, "Kannova pairing image"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 206
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public onConnected()V
    .registers 5

    .line 218
    invoke-direct {p0}, Lcom/kannova/app/AirControl$1;->live()Z

    move-result v0

    if-eqz v0, :cond_63

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->paused:Z
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$200(Lcom/kannova/app/AirControl;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_63

    .line 219
    :cond_f
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/kannova/app/AirControl;->connected:Z

    .line 220
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz v0, :cond_44
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;
    const/4 v1, 0x0
    iput v1, v0, Lcom/kannova/app/AirControl;->ambientRetries:I
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$100(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;
    move-result-object v0
    invoke-static {v0}, Lcom/kannova/app/AirUi39a;->connected(Lcom/kannova/app/MainActivity;)V

    .line 221
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$300(Lcom/kannova/app/AirControl;)Lcom/kannova/app/AirPanel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/kannova/app/AirPanel;->dismiss()V

    .line 222
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;
    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->ambient:Z
    if-nez v0, :cond_38
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$100(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$100(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    iget-object v0, v0, Lcom/kannova/app/MainActivity;->activeControls:Lcom/kannova/app/ControlCenter;

    invoke-virtual {v0}, Lcom/kannova/app/ControlCenter;->closeAll()V

    .line 223
    :cond_38
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$100(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    const-string v1, "Air Remote connected. Open Air Remote to disconnect."

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 225
    :cond_44
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    new-instance v1, Lcom/kannova/app/AirMotion;

    iget-object v2, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v2}, Lcom/kannova/app/AirControl;->access$100(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;

    move-result-object v2

    iget-object v3, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    invoke-direct {v1, v2, v3}, Lcom/kannova/app/AirMotion;-><init>(Landroid/app/Activity;Lcom/kannova/app/AirMotion$Listener;)V

    iput-object v1, v0, Lcom/kannova/app/AirControl;->motion:Lcom/kannova/app/AirMotion;

    .line 226
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    invoke-virtual {v0}, Lcom/kannova/app/AirControl;->configure()V

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$100(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;
    move-result-object v1
    invoke-static {v1, v0}, Lcom/kannova/app/AirRemoteService;->begin(Landroid/content/Context;Lcom/kannova/app/AirControl;)V
    .line 227
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$300(Lcom/kannova/app/AirControl;)Lcom/kannova/app/AirPanel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/kannova/app/AirPanel;->remote()V

    :cond_63
    :goto_63
    return-void
.end method

.method public onMessage(Ljava/lang/String;)V
    .registers 3
    invoke-static {}, Lcom/kannova/app/updates/Updates;->blocking()Z
    move-result v0
    if-nez v0, :cond_23

    .line 231
    invoke-direct {p0}, Lcom/kannova/app/AirControl$1;->live()Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;
    invoke-static {v0,p1}, Lcom/kannova/app/VoicePeer399;->receive(Lcom/kannova/app/AirControl;Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :cond_23
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;
    invoke-static {v0,p1}, Lcom/kannova/app/AirEditor39a;->receive(Lcom/kannova/app/AirControl;Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->receiver:Z

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    iget-boolean v0, v0, Lcom/kannova/app/AirControl;->connected:Z

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->paused:Z
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$200(Lcom/kannova/app/AirControl;)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->a:Lcom/kannova/app/MainActivity;
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$100(Lcom/kannova/app/AirControl;)Lcom/kannova/app/MainActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/kannova/app/MainActivity;->airCommand(Ljava/lang/String;)V

    :cond_23
    return-void
.end method

.method public onRequest(Ljava/lang/String;)V
    .registers 3

    .line 210
    invoke-direct {p0}, Lcom/kannova/app/AirControl$1;->live()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->paused:Z
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$200(Lcom/kannova/app/AirControl;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_1c

    .line 211
    :cond_f
    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    iput-object p1, v0, Lcom/kannova/app/AirControl;->phone:Ljava/lang/String;
    const/4 p1, 0x0
    iput-object p1, v0, Lcom/kannova/app/AirControl;->ticket419:Ljava/lang/String;
    iget-object p1, v0, Lcom/kannova/app/AirControl;->phone:Ljava/lang/String;

    const-string v0, "Saved • "
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :cond_1c
    .line 212
    iget-object p1, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;
    invoke-static {p1}, Lcom/kannova/app/AirControl;->access$300(Lcom/kannova/app/AirControl;)Lcom/kannova/app/AirPanel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/kannova/app/AirPanel;->approval()V

    :cond_1c
    :goto_1c
    return-void
.end method

.method public onVerify(Ljava/lang/String;)V
    .registers 5

    .line 215
    invoke-direct {p0}, Lcom/kannova/app/AirControl$1;->live()Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/kannova/app/AirControl$1;->this$0:Lcom/kannova/app/AirControl;

    # getter for: Lcom/kannova/app/AirControl;->panel:Lcom/kannova/app/AirPanel;
    invoke-static {v0}, Lcom/kannova/app/AirControl;->access$300(Lcom/kannova/app/AirControl;)Lcom/kannova/app/AirPanel;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Check that "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " appears on the receiver, then approve the connection there."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/kannova/app/AirPanel;->waiting(Ljava/lang/String;)V

    :cond_22
    return-void
.end method
