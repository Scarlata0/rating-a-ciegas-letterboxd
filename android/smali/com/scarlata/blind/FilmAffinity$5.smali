.class Lcom/scarlata/blind/FilmAffinity$5;
.super Ljava/lang/Object;
.source "FilmAffinity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/FilmAffinity;->read(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lcom/scarlata/blind/FilmAffinity$Result;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$done:[Z

.field final synthetic val$result:Lcom/scarlata/blind/FilmAffinity$Result;

.field final synthetic val$web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>([ZLandroid/webkit/WebView;Lcom/scarlata/blind/FilmAffinity$Result;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 243
    iput-object p1, p0, Lcom/scarlata/blind/FilmAffinity$5;->val$done:[Z

    iput-object p2, p0, Lcom/scarlata/blind/FilmAffinity$5;->val$web:Landroid/webkit/WebView;

    iput-object p3, p0, Lcom/scarlata/blind/FilmAffinity$5;->val$result:Lcom/scarlata/blind/FilmAffinity$Result;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 245
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$5;->val$done:[Z

    const/4 v1, 0x0

    aget-boolean v2, v0, v1

    if-eqz v2, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x1

    .line 246
    aput-boolean v2, v0, v1

    .line 247
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$5;->val$web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 248
    iget-object p0, p0, Lcom/scarlata/blind/FilmAffinity$5;->val$result:Lcom/scarlata/blind/FilmAffinity$Result;

    const-string v0, ""

    const-string v1, "{}"

    invoke-interface {p0, v0, v1}, Lcom/scarlata/blind/FilmAffinity$Result;->got(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
