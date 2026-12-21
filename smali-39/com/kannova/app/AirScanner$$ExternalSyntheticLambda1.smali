.class public final synthetic Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/ImageReader$OnImageAvailableListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirScanner;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirScanner;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/AirScanner;

    return-void
.end method


# virtual methods
.method public final onImageAvailable(Landroid/media/ImageReader;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/AirScanner;

    invoke-static {v0, p1}, Lcom/kannova/app/AirScanner;->$r8$lambda$crd4c2zqLAW8D9enmkenz1UrX4M(Lcom/kannova/app/AirScanner;Landroid/media/ImageReader;)V

    return-void
.end method
