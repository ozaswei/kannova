.class public final synthetic Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda66;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda66;->f$0:Lcom/kannova/app/MainActivity;

    iput-boolean p2, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda66;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda66;->f$0:Lcom/kannova/app/MainActivity;

    iget-boolean v1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda66;->f$1:Z

    invoke-virtual {v0, v1}, Lcom/kannova/app/MainActivity;->lambda$loadFilters$14$com-kannova-app-MainActivity(Z)V

    return-void
.end method
