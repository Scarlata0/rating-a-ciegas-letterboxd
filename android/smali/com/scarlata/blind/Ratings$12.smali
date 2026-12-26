.class Lcom/scarlata/blind/Ratings$12;
.super Ljava/lang/Object;
.source "Ratings.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/Ratings;->pressForStars(Landroid/view/View;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$back:Ljava/lang/Runnable;

.field final synthetic val$scores:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 762
    iput-object p1, p0, Lcom/scarlata/blind/Ratings$12;->val$back:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/scarlata/blind/Ratings$12;->val$scores:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 764
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 765
    invoke-static {}, Lcom/scarlata/blind/Ratings;->access$1000()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/scarlata/blind/Ratings$12;->val$back:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 766
    iget-object p0, p0, Lcom/scarlata/blind/Ratings$12;->val$scores:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/scarlata/blind/Ratings$ScoreText;

    invoke-virtual {p1, v0}, Lcom/scarlata/blind/Ratings$ScoreText;->show(Z)V

    goto :goto_0

    .line 767
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v0, :cond_1

    .line 768
    invoke-static {}, Lcom/scarlata/blind/Ratings;->access$1000()Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Lcom/scarlata/blind/Ratings$12;->val$back:Ljava/lang/Runnable;

    const-wide/16 v1, 0x4b0

    invoke-virtual {p1, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 769
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 p2, 0x3

    if-ne p1, p2, :cond_2

    .line 770
    iget-object p0, p0, Lcom/scarlata/blind/Ratings$12;->val$back:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_2
    :goto_1
    return v0
.end method
