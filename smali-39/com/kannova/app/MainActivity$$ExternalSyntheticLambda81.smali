.class public final synthetic Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda81;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/MainActivity$TextAction;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda81;->f$0:Lcom/kannova/app/MainActivity;

    iput-boolean p2, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda81;->f$1:Z

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/String;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda81;->f$0:Lcom/kannova/app/MainActivity;

    iget-boolean v1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda81;->f$1:Z

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MainActivity;->lambda$editUrl$17$com-kannova-app-MainActivity(ZLjava/lang/String;)V

    return-void
.end method
