.class public final synthetic Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirControl;

.field public final synthetic f$1:Lcom/kannova/app/AirLink;

.field public final synthetic f$2:Lcom/kannova/app/AirPanel;

.field public final synthetic f$3:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirLink;Lcom/kannova/app/AirPanel;Ljava/lang/Runnable;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda4;->f$0:Lcom/kannova/app/AirControl;

    iput-object p2, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda4;->f$1:Lcom/kannova/app/AirLink;

    iput-object p3, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda4;->f$2:Lcom/kannova/app/AirPanel;

    iput-object p4, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda4;->f$3:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda4;->f$0:Lcom/kannova/app/AirControl;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda4;->f$1:Lcom/kannova/app/AirLink;

    iget-object v2, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda4;->f$2:Lcom/kannova/app/AirPanel;

    iget-object v3, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda4;->f$3:Ljava/lang/Runnable;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/kannova/app/VoicePeer399;->lambda$10(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirLink;Lcom/kannova/app/AirPanel;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V

    return-void
.end method
