.class Lcom/scarlata/blind/Ratings$5;
.super Ljava/lang/Object;
.source "Ratings.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/Ratings;->start(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$film:Lcom/scarlata/blind/Ratings$Film;

.field final synthetic val$source:Lcom/scarlata/blind/Ratings$Source;


# direct methods
.method constructor <init>(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 281
    iput-object p1, p0, Lcom/scarlata/blind/Ratings$5;->val$film:Lcom/scarlata/blind/Ratings$Film;

    iput-object p2, p0, Lcom/scarlata/blind/Ratings$5;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iput-object p3, p0, Lcom/scarlata/blind/Ratings$5;->val$c:Landroid/content/Context;

    iput-object p4, p0, Lcom/scarlata/blind/Ratings$5;->val$box:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    .line 287
    :try_start_0
    iget-object v1, p0, Lcom/scarlata/blind/Ratings$5;->val$film:Lcom/scarlata/blind/Ratings$Film;

    iget-object v2, p0, Lcom/scarlata/blind/Ratings$5;->val$source:Lcom/scarlata/blind/Ratings$Source;

    invoke-virtual {v1, v2}, Lcom/scarlata/blind/Ratings$Film;->idOn(Lcom/scarlata/blind/Ratings$Source;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 288
    :try_start_1
    iget-object v2, p0, Lcom/scarlata/blind/Ratings$5;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iget-object v2, v2, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    const-string v3, "imdb"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    if-eqz v1, :cond_0

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/scarlata/blind/Ratings$5;->val$c:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "lbxr-imdb.tsv.gz"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v1}, Lcom/scarlata/blind/Ratings;->imdbRating(Ljava/io/File;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    move-object v5, v2

    move-object v2, v0

    move-object v0, v5

    goto :goto_1

    :catch_0
    move-exception v2

    goto :goto_1

    :catch_1
    move-exception v2

    move-object v1, v0

    :goto_1
    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_2

    :cond_1
    const/4 v2, 0x0

    .line 295
    :goto_2
    invoke-static {}, Lcom/scarlata/blind/Ratings;->access$900()Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lcom/scarlata/blind/Ratings$5$1;

    invoke-direct {v4, p0, v1, v2, v0}, Lcom/scarlata/blind/Ratings$5$1;-><init>(Lcom/scarlata/blind/Ratings$5;Ljava/lang/String;ZLorg/json/JSONObject;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
