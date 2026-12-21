.class final Lcom/kannova/app/FilterRules$Rule;
.super Ljava/lang/Object;
.source "FilterRules.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kannova/app/FilterRules;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Rule"
.end annotation


# instance fields
.field final exception:Z

.field final firstOnly:Z

.field final path:Ljava/lang/String;

.field final separator:Z

.field final thirdOnly:Z

.field final tracker:Z


# direct methods
.method constructor <init>(Ljava/lang/String;ZZZZZ)V
    .registers 7

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kannova/app/FilterRules$Rule;->path:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/kannova/app/FilterRules$Rule;->exception:Z

    iput-boolean p3, p0, Lcom/kannova/app/FilterRules$Rule;->thirdOnly:Z

    iput-boolean p4, p0, Lcom/kannova/app/FilterRules$Rule;->firstOnly:Z

    iput-boolean p5, p0, Lcom/kannova/app/FilterRules$Rule;->tracker:Z

    iput-boolean p6, p0, Lcom/kannova/app/FilterRules$Rule;->separator:Z

    return-void
.end method


# virtual methods
.method matches(Ljava/lang/String;ZI)Z
    .registers 7

    .line 15
    iget-boolean v0, p0, Lcom/kannova/app/FilterRules$Rule;->thirdOnly:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    if-eqz p2, :cond_d

    :cond_7
    iget-boolean v0, p0, Lcom/kannova/app/FilterRules$Rule;->firstOnly:Z

    if-eqz v0, :cond_e

    if-eqz p2, :cond_e

    :cond_d
    return v1

    .line 16
    :cond_e
    iget-boolean v0, p0, Lcom/kannova/app/FilterRules$Rule;->exception:Z

    const/4 v2, 0x1

    if-nez v0, :cond_18

    if-nez p2, :cond_18

    if-ne p3, v2, :cond_18

    return v1

    .line 17
    :cond_18
    iget-object p2, p0, Lcom/kannova/app/FilterRules$Rule;->path:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_21

    return v1

    .line 18
    :cond_21
    iget-boolean p2, p0, Lcom/kannova/app/FilterRules$Rule;->separator:Z

    if-eqz p2, :cond_52

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    iget-object p3, p0, Lcom/kannova/app/FilterRules$Rule;->path:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    if-le p2, p3, :cond_52

    .line 19
    iget-object p2, p0, Lcom/kannova/app/FilterRules$Rule;->path:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    .line 20
    invoke-static {p1}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result p2

    if-nez p2, :cond_51

    const/16 p2, 0x5f

    if-eq p1, p2, :cond_51

    const/16 p2, 0x2d

    if-eq p1, p2, :cond_51

    const/16 p2, 0x2e

    if-eq p1, p2, :cond_51

    const/16 p2, 0x25

    if-ne p1, p2, :cond_52

    :cond_51
    return v1

    :cond_52
    return v2
.end method
