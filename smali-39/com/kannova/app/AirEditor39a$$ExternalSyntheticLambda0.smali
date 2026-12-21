.class public final synthetic Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirControl;

.field public final synthetic f$1:Lcom/kannova/app/AirEditor39a$Phone;

.field public final synthetic f$2:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Phone;Landroid/widget/EditText;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda0;->f$0:Lcom/kannova/app/AirControl;

    iput-object p2, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda0;->f$1:Lcom/kannova/app/AirEditor39a$Phone;

    iput-object p3, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda0;->f$2:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda0;->f$0:Lcom/kannova/app/AirControl;

    iget-object v1, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda0;->f$1:Lcom/kannova/app/AirEditor39a$Phone;

    iget-object v2, p0, Lcom/kannova/app/AirEditor39a$$ExternalSyntheticLambda0;->f$2:Landroid/widget/EditText;

    invoke-static {v0, v1, v2}, Lcom/kannova/app/AirEditor39a;->lambda$2(Lcom/kannova/app/AirControl;Lcom/kannova/app/AirEditor39a$Phone;Landroid/widget/EditText;)V

    return-void
.end method
