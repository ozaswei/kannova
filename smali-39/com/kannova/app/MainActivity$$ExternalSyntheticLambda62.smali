.class public final synthetic Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda62;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/MainActivity$Choice;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity;ILorg/json/JSONArray;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda62;->f$0:Lcom/kannova/app/MainActivity;

    iput p2, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda62;->f$1:I

    iput-object p3, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda62;->f$2:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public final pick(I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda62;->f$0:Lcom/kannova/app/MainActivity;

    iget v1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda62;->f$1:I

    iget-object v2, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda62;->f$2:Lorg/json/JSONArray;

    invoke-virtual {v0, v1, v2, p1}, Lcom/kannova/app/MainActivity;->lambda$favoritesAdvanced$48$com-kannova-app-MainActivity(ILorg/json/JSONArray;I)V

    return-void
.end method
