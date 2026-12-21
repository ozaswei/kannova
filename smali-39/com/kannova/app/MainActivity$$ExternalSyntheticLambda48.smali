.class public final synthetic Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda48;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/MainActivity$IntAction;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity;ILjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda48;->f$0:Lcom/kannova/app/MainActivity;

    iput p2, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda48;->f$1:I

    iput-object p3, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda48;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda48;->f$0:Lcom/kannova/app/MainActivity;

    iget v1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda48;->f$1:I

    iget-object v2, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda48;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lcom/kannova/app/MainActivity;->lambda$displayAdvanced$24$com-kannova-app-MainActivity(ILjava/lang/String;I)V

    return-void
.end method
