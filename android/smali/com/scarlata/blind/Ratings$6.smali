.class Lcom/scarlata/blind/Ratings$6;
.super Ljava/lang/Object;
.source "Ratings.java"

# interfaces
.implements Lcom/scarlata/blind/Ratings$Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/Ratings;->readFilm(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$film:Lcom/scarlata/blind/Ratings$Film;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$source:Lcom/scarlata/blind/Ratings$Source;


# direct methods
.method constructor <init>(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 440
    iput-object p1, p0, Lcom/scarlata/blind/Ratings$6;->val$film:Lcom/scarlata/blind/Ratings$Film;

    iput-object p2, p0, Lcom/scarlata/blind/Ratings$6;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iput-object p3, p0, Lcom/scarlata/blind/Ratings$6;->val$box:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/scarlata/blind/Ratings$6;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public got(Ljava/lang/String;)V
    .locals 4

    .line 443
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 444
    const-string p1, "found"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 445
    iget-object p1, p0, Lcom/scarlata/blind/Ratings$6;->val$film:Lcom/scarlata/blind/Ratings$Film;

    iget-object v1, p0, Lcom/scarlata/blind/Ratings$6;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iget-object v2, p0, Lcom/scarlata/blind/Ratings$6;->val$box:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/scarlata/blind/Ratings$6;->val$id:Ljava/lang/String;

    invoke-static {p1, v1, v2, v3, v0}, Lcom/scarlata/blind/Ratings;->access$900(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_0

    .line 444
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "not a film page"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 447
    :catch_0
    iget-object p1, p0, Lcom/scarlata/blind/Ratings$6;->val$film:Lcom/scarlata/blind/Ratings$Film;

    iget-object v0, p0, Lcom/scarlata/blind/Ratings$6;->val$source:Lcom/scarlata/blind/Ratings$Source;

    iget-object v1, p0, Lcom/scarlata/blind/Ratings$6;->val$box:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/scarlata/blind/Ratings$6;->val$id:Ljava/lang/String;

    invoke-static {p1, v0, v1, p0}, Lcom/scarlata/blind/Ratings;->access$800(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
