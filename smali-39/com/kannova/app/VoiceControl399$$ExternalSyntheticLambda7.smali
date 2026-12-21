.class public final synthetic Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/VoiceControl399;

.field public final synthetic f$1:Lcom/kannova/app/VoicePolicy399$Document;

.field public final synthetic f$2:[Landroid/media/AudioDeviceInfo;

.field public final synthetic f$3:[I

.field public final synthetic f$4:Landroid/media/AudioManager;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/VoiceControl399;Lcom/kannova/app/VoicePolicy399$Document;[Landroid/media/AudioDeviceInfo;[ILandroid/media/AudioManager;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda7;->f$0:Lcom/kannova/app/VoiceControl399;

    iput-object p2, p0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda7;->f$1:Lcom/kannova/app/VoicePolicy399$Document;

    iput-object p3, p0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda7;->f$2:[Landroid/media/AudioDeviceInfo;

    iput-object p4, p0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda7;->f$3:[I

    iput-object p5, p0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda7;->f$4:Landroid/media/AudioManager;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 10

    .line 0
    iget-object v0, p0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda7;->f$0:Lcom/kannova/app/VoiceControl399;

    iget-object v1, p0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda7;->f$1:Lcom/kannova/app/VoicePolicy399$Document;

    iget-object v2, p0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda7;->f$2:[Landroid/media/AudioDeviceInfo;

    iget-object v3, p0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda7;->f$3:[I

    iget-object v4, p0, Lcom/kannova/app/VoiceControl399$$ExternalSyntheticLambda7;->f$4:Landroid/media/AudioManager;

    move-object v5, p1

    move v6, p2

    invoke-virtual/range {v0 .. v6}, Lcom/kannova/app/VoiceControl399;->lambda$11$com-kannova-app-VoiceControl399(Lcom/kannova/app/VoicePolicy399$Document;[Landroid/media/AudioDeviceInfo;[ILandroid/media/AudioManager;Landroid/content/DialogInterface;I)V

    return-void
.end method
