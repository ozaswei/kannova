.class public final synthetic Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda60;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kannova/app/MainActivity$Choice;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity;

.field public final synthetic f$1:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity;[Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda60;->f$0:Lcom/kannova/app/MainActivity;

    iput-object p2, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda60;->f$1:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final pick(I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda60;->f$0:Lcom/kannova/app/MainActivity;

    iget-object v1, p0, Lcom/kannova/app/MainActivity$$ExternalSyntheticLambda60;->f$1:[Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/kannova/app/MainActivity;->lambda$settingsAdvanced$67$com-kannova-app-MainActivity([Ljava/lang/String;I)V

    return-void
.end method
