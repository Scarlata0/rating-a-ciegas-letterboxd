.class Lcom/scarlata/blind/FilmAffinity$9;
.super Ljava/lang/Object;
.source "FilmAffinity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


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

.field final synthetic val$back:Ljava/lang/Runnable;

.field final synthetic val$of5:Landroid/text/SpannableString;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Landroid/widget/TextView;Landroid/text/SpannableString;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 401
    iput-object p1, p0, Lcom/scarlata/blind/FilmAffinity$9;->val$back:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/scarlata/blind/FilmAffinity$9;->val$avg:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/scarlata/blind/FilmAffinity$9;->val$of5:Landroid/text/SpannableString;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 403
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 404
    invoke-static {}, Lcom/scarlata/blind/FilmAffinity;->access$400()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/scarlata/blind/FilmAffinity$9;->val$back:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 405
    iget-object p1, p0, Lcom/scarlata/blind/FilmAffinity$9;->val$avg:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/scarlata/blind/FilmAffinity$9;->val$of5:Landroid/text/SpannableString;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 406
    iget-object p0, p0, Lcom/scarlata/blind/FilmAffinity$9;->val$avg:Landroid/widget/TextView;

    const p1, -0x221101

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 407
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v0, :cond_1

    .line 408
    invoke-static {}, Lcom/scarlata/blind/FilmAffinity;->access$400()Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Lcom/scarlata/blind/FilmAffinity$9;->val$back:Ljava/lang/Runnable;

    const-wide/16 v1, 0x4b0

    invoke-virtual {p1, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 409
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 p2, 0x3

    if-ne p1, p2, :cond_2

    .line 410
    iget-object p0, p0, Lcom/scarlata/blind/FilmAffinity$9;->val$back:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_2
    :goto_0
    return v0
.end method
