.class public final synthetic Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda63;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/MainActivity$TextAction;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda63;->f$0:Lcom/kannova/app/MainActivity;

    iput p2, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda63;->f$1:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/String;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda63;->f$0:Lcom/kannova/app/MainActivity;

    iget v1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda63;->f$1:I

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MainActivity;->lambda$favoritesAdvanced$50$com-kannova-app-MainActivity(ILjava/lang/String;)V

    return-void
.end method
