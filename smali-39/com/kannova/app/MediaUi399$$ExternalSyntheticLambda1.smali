.class public final synthetic Lcom/kannova/app/MediaUi399$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity;

.field public final synthetic f$1:Landroid/widget/VideoView;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MediaUi399$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/MainActivity;

    iput-object p2, p0, Lcom/kannova/app/MediaUi399$$ExternalSyntheticLambda1;->f$1:Landroid/widget/VideoView;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MediaUi399$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/MainActivity;

    iget-object v1, p0, Lcom/kannova/app/MediaUi399$$ExternalSyntheticLambda1;->f$1:Landroid/widget/VideoView;

    invoke-static {v0, v1, p1, p2, p3}, Lcom/kannova/app/MediaUi399;->lambda$1(Lcom/kannova/app/MainActivity;Landroid/widget/VideoView;Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method
