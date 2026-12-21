.class public final synthetic Lcom/kannova/app/LegacyDialogs$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Dialog;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/LegacyDialogs$$ExternalSyntheticLambda0;->f$0:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/kannova/app/LegacyDialogs$$ExternalSyntheticLambda0;->f$0:Landroid/app/Dialog;

    check-cast p1, Lcom/kannova/app/LegacyDialogs$Local;

    invoke-static {v0, p1}, Lcom/kannova/app/LegacyDialogs;->lambda$0(Landroid/app/Dialog;Lcom/kannova/app/LegacyDialogs$Local;)Z

    move-result p1

    return p1
.end method
