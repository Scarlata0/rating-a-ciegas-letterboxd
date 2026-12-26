.class Lcom/scarlata/blind/Ratings$7;
.super Ljava/lang/Object;
.source "Ratings.java"

# interfaces
.implements Lcom/scarlata/blind/Ratings$Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/Ratings;->search(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$film:Lcom/scarlata/blind/Ratings$Film;

.field final synthetic val$source:Lcom/scarlata/blind/Ratings$Source;


# direct methods
.method constructor <init>(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 405
    iput-object p1, p0, Lcom/scarlata/blind/Ratings$7;->val$film:Lcom/scarlata/blind/Ratings$Film;

    iput-object p2, p0, Lcom/scarlata/blind/Ratings$7;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iput-object p3, p0, Lcom/scarlata/blind/Ratings$7;->val$box:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public got(Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x0

    .line 408
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 409
    const-string p1, "found"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 410
    const-string p1, "ids"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 411
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/scarlata/blind/Ratings$7;->val$film:Lcom/scarlata/blind/Ratings$Film;

    iget-object v2, p0, Lcom/scarlata/blind/Ratings$7;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iget-object v3, p0, Lcom/scarlata/blind/Ratings$7;->val$box:Landroid/widget/LinearLayout;

    const/4 v4, 0x0

    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v2, v3, p1}, Lcom/scarlata/blind/Ratings;->access$500(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    goto :goto_0

    .line 412
    :cond_0
    iget-object p1, p0, Lcom/scarlata/blind/Ratings$7;->val$film:Lcom/scarlata/blind/Ratings$Film;

    iget-object v1, p0, Lcom/scarlata/blind/Ratings$7;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iget-object v2, p0, Lcom/scarlata/blind/Ratings$7;->val$box:Landroid/widget/LinearLayout;

    invoke-static {p1, v1, v2, v0, v0}, Lcom/scarlata/blind/Ratings;->access$800(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_0

    .line 409
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const-string v1, "not a results page"

    invoke-direct {p1, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 414
    :catch_0
    iget-object p1, p0, Lcom/scarlata/blind/Ratings$7;->val$film:Lcom/scarlata/blind/Ratings$Film;

    iget-object v1, p0, Lcom/scarlata/blind/Ratings$7;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iget-object p0, p0, Lcom/scarlata/blind/Ratings$7;->val$box:Landroid/widget/LinearLayout;

    invoke-static {p1, v1, p0, v0}, Lcom/scarlata/blind/Ratings;->access$700(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
