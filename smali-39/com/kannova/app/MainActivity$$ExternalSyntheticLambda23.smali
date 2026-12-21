.class public final synthetic Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity;

.field public final synthetic f$1:Landroid/widget/VideoView;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda23;->f$0:Lcom/kannova/app/MainActivity;

    iput-object p2, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda23;->f$1:Landroid/widget/VideoView;

    return-void
.end method


# virtual methods
.method public final onPrepared(Landroid/media/MediaPlayer;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda23;->f$0:Lcom/kannova/app/MainActivity;

    iget-object v1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda23;->f$1:Landroid/widget/VideoView;

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MainActivity;->lambda$nativePlayUri$77$com-kannova-app-MainActivity(Landroid/widget/VideoView;Landroid/media/MediaPlayer;)V

    return-void
.end method
