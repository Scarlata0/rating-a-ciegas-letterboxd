.class Lcom/scarlata/blind/Ratings$9$1;
.super Ljava/lang/Object;
.source "Ratings.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/Ratings$9;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/scarlata/blind/Ratings$9;


# direct methods
.method constructor <init>(Lcom/scarlata/blind/Ratings$9;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 509
    iput-object p1, p0, Lcom/scarlata/blind/Ratings$9$1;->this$0:Lcom/scarlata/blind/Ratings$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 509
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/scarlata/blind/Ratings$9$1;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 3

    .line 511
    iget-object v0, p0, Lcom/scarlata/blind/Ratings$9$1;->this$0:Lcom/scarlata/blind/Ratings$9;

    iget-object v0, v0, Lcom/scarlata/blind/Ratings$9;->val$done:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    return-void

    .line 512
    :cond_0
    iget-object v0, p0, Lcom/scarlata/blind/Ratings$9$1;->this$0:Lcom/scarlata/blind/Ratings$9;

    iget-object v0, v0, Lcom/scarlata/blind/Ratings$9;->val$done:[Z

    const/4 v2, 0x1

    aput-boolean v2, v0, v1

    .line 513
    invoke-static {}, Lcom/scarlata/blind/Ratings;->access$1000()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/scarlata/blind/Ratings$9$1;->this$0:Lcom/scarlata/blind/Ratings$9;

    iget-object v1, v1, Lcom/scarlata/blind/Ratings$9;->val$timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 514
    iget-object v0, p0, Lcom/scarlata/blind/Ratings$9$1;->this$0:Lcom/scarlata/blind/Ratings$9;

    iget-object v0, v0, Lcom/scarlata/blind/Ratings$9;->val$web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 515
    iget-object p0, p0, Lcom/scarlata/blind/Ratings$9$1;->this$0:Lcom/scarlata/blind/Ratings$9;

    iget-object p0, p0, Lcom/scarlata/blind/Ratings$9;->val$result:Lcom/scarlata/blind/Ratings$Result;

    if-nez p1, :cond_1

    const-string p1, "{}"

    :cond_1
    invoke-interface {p0, p1}, Lcom/scarlata/blind/Ratings$Result;->got(Ljava/lang/String;)V

    return-void
.end method
