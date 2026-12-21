.class public final synthetic Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/MainActivity$IntAction;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/MainActivity$IntAction;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda26;->f$0:Lcom/kannova/app/MainActivity$IntAction;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/ControlCenter$$ExternalSyntheticLambda26;->f$0:Lcom/kannova/app/MainActivity$IntAction;

    invoke-static {v0, p1, p2}, Lcom/kannova/app/ControlCenter;->lambda$toggle$23(Lcom/kannova/app/MainActivity$IntAction;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
