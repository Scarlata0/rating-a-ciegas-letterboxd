.class Lcom/scarlata/blind/FilmAffinity$6;
.super Landroid/webkit/WebViewClient;
.source "FilmAffinity.java"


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

.field final synthetic val$js:Ljava/lang/String;

.field final synthetic val$result:Lcom/scarlata/blind/FilmAffinity$Result;

.field final synthetic val$timeout:Ljava/lang/Runnable;

.field final synthetic val$web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>([ZLjava/lang/String;Ljava/lang/Runnable;Landroid/webkit/WebView;Lcom/scarlata/blind/FilmAffinity$Result;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lcom/scarlata/blind/FilmAffinity$6;->val$done:[Z

    iput-object p2, p0, Lcom/scarlata/blind/FilmAffinity$6;->val$js:Ljava/lang/String;

    iput-object p3, p0, Lcom/scarlata/blind/FilmAffinity$6;->val$timeout:Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/scarlata/blind/FilmAffinity$6;->val$web:Landroid/webkit/WebView;

    iput-object p5, p0, Lcom/scarlata/blind/FilmAffinity$6;->val$result:Lcom/scarlata/blind/FilmAffinity$Result;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 265
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$6;->val$done:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    return-void

    .line 266
    :cond_0
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$6;->val$js:Ljava/lang/String;

    new-instance v1, Lcom/scarlata/blind/FilmAffinity$6$1;

    invoke-direct {v1, p0, p2}, Lcom/scarlata/blind/FilmAffinity$6$1;-><init>(Lcom/scarlata/blind/FilmAffinity$6;Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 1

    .line 259
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 260
    const-string p1, "filmaffinity.com"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, ".filmaffinity.com"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x0

    goto :goto_0

    .line 261
    :cond_1
    new-instance p0, Landroid/webkit/WebResourceResponse;

    new-instance p1, Ljava/io/ByteArrayInputStream;

    const/4 p2, 0x0

    new-array p2, p2, [B

    invoke-direct {p1, p2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string p2, "text/plain"

    const-string v0, "utf-8"

    invoke-direct {p0, p2, v0, p1}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    :goto_0
    return-object p0
.end method
