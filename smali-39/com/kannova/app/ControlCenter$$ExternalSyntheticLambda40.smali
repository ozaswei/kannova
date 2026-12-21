.class public final synthetic Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/MainActivity$IntAction;


# instance fields
.field public final synthetic f$0:[I


# direct methods
.method public synthetic constructor <init>([I)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda40;->f$0:[I

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda40;->f$0:[I

    invoke-static {v0, p1}, Lcom/kannova/app/ControlCenter;->lambda$slider$26([II)V

    return-void
.end method
