.class Lcom/scarlata/blind/Ratings$9;
.super Landroid/webkit/WebViewClient;
.source "Ratings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/Ratings;->read(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lcom/scarlata/blind/Ratings$Result;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$done:[Z

.field final synthetic val$js:Ljava/lang/String;

.field final synthetic val$result:Lcom/scarlata/blind/Ratings$Result;

.field final synthetic val$site:Ljava/lang/String;

.field final synthetic val$timeout:Ljava/lang/Runnable;

.field final synthetic val$web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Ljava/lang/String;[ZLjava/lang/String;Ljava/lang/Runnable;Landroid/webkit/WebView;Lcom/scarlata/blind/Ratings$Result;)V
    .locals 0

    .line 500
    iput-object p1, p0, Lcom/scarlata/blind/Ratings$9;->val$site:Ljava/lang/String;

    iput-object p2, p0, Lcom/scarlata/blind/Ratings$9;->val$done:[Z

    iput-object p3, p0, Lcom/scarlata/blind/Ratings$9;->val$js:Ljava/lang/String;

    iput-object p4, p0, Lcom/scarlata/blind/Ratings$9;->val$timeout:Ljava/lang/Runnable;

    iput-object p5, p0, Lcom/scarlata/blind/Ratings$9;->val$web:Landroid/webkit/WebView;

    iput-object p6, p0, Lcom/scarlata/blind/Ratings$9;->val$result:Lcom/scarlata/blind/Ratings$Result;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    .line 508
    iget-object p2, p0, Lcom/scarlata/blind/Ratings$9;->val$done:[Z

    const/4 v0, 0x0

    aget-boolean p2, p2, v0

    if-eqz p2, :cond_0

    return-void

    .line 509
    :cond_0
    iget-object p2, p0, Lcom/scarlata/blind/Ratings$9;->val$js:Ljava/lang/String;

    new-instance v0, Lcom/scarlata/blind/Ratings$9$1;

    invoke-direct {v0, p0}, Lcom/scarlata/blind/Ratings$9$1;-><init>(Lcom/scarlata/blind/Ratings$9;)V

    invoke-virtual {p1, p2, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 1

    .line 502
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 503
    iget-object p2, p0, Lcom/scarlata/blind/Ratings$9;->val$site:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/scarlata/blind/Ratings$9;->val$site:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x0

    goto :goto_0

    .line 504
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
