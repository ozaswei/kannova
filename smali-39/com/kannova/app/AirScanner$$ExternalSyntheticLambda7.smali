.class public final synthetic Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirScanner;

.field public final synthetic f$1:Landroid/util/Size;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirScanner;Landroid/util/Size;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda7;->f$0:Lcom/kannova/app/AirScanner;

    iput-object p2, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda7;->f$1:Landroid/util/Size;

    iput p3, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda7;->f$2:I

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 22

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda7;->f$0:Lcom/kannova/app/AirScanner;

    iget-object v1, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda7;->f$1:Landroid/util/Size;

    iget v2, p0, Lcom/kannova/app/AirScanner$$ExternalSyntheticLambda7;->f$2:I

    move-object v3, p1

    move v4, p2

    move v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    invoke-virtual/range {v0 .. v11}, Lcom/kannova/app/AirScanner;->lambda$selectCamera$3$com-kannova-app-AirScanner(Landroid/util/Size;ILandroid/view/View;IIIIIIII)V

    return-void
.end method
