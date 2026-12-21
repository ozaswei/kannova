.class public final synthetic Lcom/kannova/app/AirHid$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kannova/app/AirHid;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/kannova/app/AirHid;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda7;->f$0:Lcom/kannova/app/AirHid;

    iput-object p2, p0, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda7;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda7;->f$0:Lcom/kannova/app/AirHid;

    iget-object v1, p0, Lcom/kannova/app/AirHid$$ExternalSyntheticLambda7;->f$1:Ljava/util/List;

    invoke-virtual {v0, v1, p1, p2}, Lcom/kannova/app/AirHid;->lambda$start$2$com-kannova-app-AirHid(Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method
