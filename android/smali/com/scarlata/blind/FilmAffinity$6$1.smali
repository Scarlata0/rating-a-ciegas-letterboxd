.class Lcom/scarlata/blind/FilmAffinity$6$1;
.super Ljava/lang/Object;
.source "FilmAffinity.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/FilmAffinity$6;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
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
.field final synthetic this$0:Lcom/scarlata/blind/FilmAffinity$6;

.field final synthetic val$finished:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/scarlata/blind/FilmAffinity$6;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 266
    iput-object p1, p0, Lcom/scarlata/blind/FilmAffinity$6$1;->this$0:Lcom/scarlata/blind/FilmAffinity$6;

    iput-object p2, p0, Lcom/scarlata/blind/FilmAffinity$6$1;->val$finished:Ljava/lang/String;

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

    .line 266
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/scarlata/blind/FilmAffinity$6$1;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 3

    .line 268
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$6$1;->this$0:Lcom/scarlata/blind/FilmAffinity$6;

    iget-object v0, v0, Lcom/scarlata/blind/FilmAffinity$6;->val$done:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    return-void

    .line 269
    :cond_0
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$6$1;->this$0:Lcom/scarlata/blind/FilmAffinity$6;

    iget-object v0, v0, Lcom/scarlata/blind/FilmAffinity$6;->val$done:[Z

    const/4 v2, 0x1

    aput-boolean v2, v0, v1

    .line 270
    invoke-static {}, Lcom/scarlata/blind/FilmAffinity;->access$400()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/scarlata/blind/FilmAffinity$6$1;->this$0:Lcom/scarlata/blind/FilmAffinity$6;

    iget-object v1, v1, Lcom/scarlata/blind/FilmAffinity$6;->val$timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 271
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$6$1;->this$0:Lcom/scarlata/blind/FilmAffinity$6;

    iget-object v0, v0, Lcom/scarlata/blind/FilmAffinity$6;->val$web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 272
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$6$1;->this$0:Lcom/scarlata/blind/FilmAffinity$6;

    iget-object v0, v0, Lcom/scarlata/blind/FilmAffinity$6;->val$result:Lcom/scarlata/blind/FilmAffinity$Result;

    iget-object p0, p0, Lcom/scarlata/blind/FilmAffinity$6$1;->val$finished:Ljava/lang/String;

    if-nez p1, :cond_1

    const-string p1, "{}"

    :cond_1
    invoke-interface {v0, p0, p1}, Lcom/scarlata/blind/FilmAffinity$Result;->got(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
