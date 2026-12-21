.class public final synthetic Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity$IntAction;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity$IntAction;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda27;->f$0:Lcom/kannova/app/MainActivity$IntAction;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda27;->f$0:Lcom/kannova/app/MainActivity$IntAction;

    invoke-static {v0, p1, p2}, Lcom/kannova/app/ControlCenter;->lambda$radio$24(Lcom/kannova/app/MainActivity$IntAction;Landroid/widget/RadioGroup;I)V

    return-void
.end method
