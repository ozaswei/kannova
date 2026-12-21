.class public final synthetic Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity;

.field public final synthetic f$1:Lcom/kannova/app/GeckoBrowser;

.field public final synthetic f$2:Lcom/kannova/app/AirControl;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Lcom/kannova/app/AirControl;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/MainActivity;

    iput-object p2, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;->f$1:Lcom/kannova/app/GeckoBrowser;

    iput-object p3, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;->f$2:Lcom/kannova/app/AirControl;

    iput-object p4, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;->f$4:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;->f$5:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 11

    .line 0
    iget-object v0, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/MainActivity;

    iget-object v1, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;->f$1:Lcom/kannova/app/GeckoBrowser;

    iget-object v2, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;->f$2:Lcom/kannova/app/AirControl;

    iget-object v3, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;->f$4:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/kannova/app/VoicePeer399$$ExternalSyntheticLambda1;->f$5:Z

    move-object v6, p1

    move v7, p2

    invoke-static/range {v0 .. v7}, Lcom/kannova/app/VoicePeer399;->lambda$1(Lcom/kannova/app/MainActivity;Lcom/kannova/app/GeckoBrowser;Lcom/kannova/app/AirControl;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/DialogInterface;I)V

    return-void
.end method
