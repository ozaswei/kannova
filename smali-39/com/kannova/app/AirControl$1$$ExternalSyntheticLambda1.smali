.class public final synthetic Lcom/kannova/app/AirControl$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirControl$1;

.field public final synthetic f$1:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirControl$1;Landroid/graphics/Bitmap;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirControl$1$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/AirControl$1;

    iput-object p2, p0, Lcom/kannova/app/AirControl$1$$ExternalSyntheticLambda1;->f$1:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirControl$1$$ExternalSyntheticLambda1;->f$0:Lcom/kannova/app/AirControl$1;

    iget-object v1, p0, Lcom/kannova/app/AirControl$1$$ExternalSyntheticLambda1;->f$1:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Lcom/kannova/app/AirControl$1;->lambda$onCode$0$com-kannova-app-AirControl$1(Landroid/graphics/Bitmap;)V

    return-void
.end method
