.class Lcom/scarlata/blind/FilmAffinity$3;
.super Ljava/lang/Object;
.source "FilmAffinity.java"

# interfaces
.implements Lcom/scarlata/blind/FilmAffinity$Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/FilmAffinity;->loadFilm(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$cache:Landroid/content/SharedPreferences;

.field final synthetic val$film:Lcom/scarlata/blind/FilmAffinity$Film;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/SharedPreferences;Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 181
    iput-object p1, p0, Lcom/scarlata/blind/FilmAffinity$3;->val$id:Ljava/lang/String;

    iput-object p2, p0, Lcom/scarlata/blind/FilmAffinity$3;->val$cache:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lcom/scarlata/blind/FilmAffinity$3;->val$film:Lcom/scarlata/blind/FilmAffinity$Film;

    iput-object p4, p0, Lcom/scarlata/blind/FilmAffinity$3;->val$box:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public got(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 184
    const-string p1, "votes"

    const-string v0, "avg"

    const-string v1, "bars"

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 185
    const-string p2, "found"

    invoke-virtual {v2, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 186
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "id"

    iget-object v4, p0, Lcom/scarlata/blind/FilmAffinity$3;->val$id:Ljava/lang/String;

    invoke-virtual {p2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    .line 187
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v3

    const-wide/16 v4, 0x0

    if-eqz v3, :cond_0

    move-wide v6, v4

    goto :goto_0

    :cond_0
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v6, 0x2c

    const/16 v7, 0x2e

    invoke-virtual {v3, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v6

    :goto_0
    cmpl-double v3, v6, v4

    if-lez v3, :cond_1

    .line 188
    invoke-virtual {p2, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 189
    :cond_1
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    const/16 v0, 0xa

    if-ne p1, v0, :cond_2

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {p2, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 190
    :cond_2
    iget-object p1, p0, Lcom/scarlata/blind/FilmAffinity$3;->val$cache:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$3;->val$film:Lcom/scarlata/blind/FilmAffinity$Film;

    invoke-static {p1, v0, p2}, Lcom/scarlata/blind/FilmAffinity;->access$500(Landroid/content/SharedPreferences;Lcom/scarlata/blind/FilmAffinity$Film;Lorg/json/JSONObject;)V

    .line 191
    iget-object p1, p0, Lcom/scarlata/blind/FilmAffinity$3;->val$film:Lcom/scarlata/blind/FilmAffinity$Film;

    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$3;->val$box:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-static {p1, v0, p2, v1}, Lcom/scarlata/blind/FilmAffinity;->access$600(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V

    goto :goto_1

    .line 185
    :cond_3
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "not a film page"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 193
    :catch_0
    iget-object p1, p0, Lcom/scarlata/blind/FilmAffinity$3;->val$film:Lcom/scarlata/blind/FilmAffinity$Film;

    iget-object p2, p0, Lcom/scarlata/blind/FilmAffinity$3;->val$box:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/scarlata/blind/FilmAffinity$3;->val$id:Ljava/lang/String;

    invoke-static {p0}, Lcom/scarlata/blind/FilmAffinity;->access$700(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "No se pudo leer FilmAffinity. T\u00f3calo para abrirla."

    invoke-static {p1, p2, p0, v0}, Lcom/scarlata/blind/FilmAffinity;->access$600(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
