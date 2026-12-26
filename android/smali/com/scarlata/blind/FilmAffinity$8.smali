.class Lcom/scarlata/blind/FilmAffinity$8;
.super Ljava/lang/Object;
.source "FilmAffinity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/FilmAffinity;->pressForStars(Landroid/view/View;Landroid/widget/TextView;D)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$avg:Landroid/widget/TextView;

.field final synthetic val$of10:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 395
    iput-object p1, p0, Lcom/scarlata/blind/FilmAffinity$8;->val$avg:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/scarlata/blind/FilmAffinity$8;->val$of10:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 397
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$8;->val$avg:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/scarlata/blind/FilmAffinity$8;->val$of10:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 398
    iget-object p0, p0, Lcom/scarlata/blind/FilmAffinity$8;->val$avg:Landroid/widget/TextView;

    const v0, -0x665545

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method
