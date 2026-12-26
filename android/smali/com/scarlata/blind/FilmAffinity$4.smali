.class Lcom/scarlata/blind/FilmAffinity$4;
.super Ljava/lang/Object;
.source "FilmAffinity.java"

# interfaces
.implements Lcom/scarlata/blind/FilmAffinity$Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scarlata/blind/FilmAffinity;->search(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$cache:Landroid/content/SharedPreferences;

.field final synthetic val$film:Lcom/scarlata/blind/FilmAffinity$Film;


# direct methods
.method constructor <init>(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 215
    iput-object p1, p0, Lcom/scarlata/blind/FilmAffinity$4;->val$film:Lcom/scarlata/blind/FilmAffinity$Film;

    iput-object p2, p0, Lcom/scarlata/blind/FilmAffinity$4;->val$box:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/scarlata/blind/FilmAffinity$4;->val$cache:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public got(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const/4 p1, 0x0

    .line 218
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 219
    const-string p2, "found"

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 220
    const-string p2, "ids"

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 221
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 222
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$4;->val$film:Lcom/scarlata/blind/FilmAffinity$Film;

    iget-object v1, p0, Lcom/scarlata/blind/FilmAffinity$4;->val$box:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/scarlata/blind/FilmAffinity$4;->val$cache:Landroid/content/SharedPreferences;

    const/4 v3, 0x0

    invoke-virtual {p2, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, v1, v2, p2}, Lcom/scarlata/blind/FilmAffinity;->access$200(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void

    .line 225
    :cond_0
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 226
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$4;->val$cache:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/scarlata/blind/FilmAffinity$4;->val$film:Lcom/scarlata/blind/FilmAffinity$Film;

    invoke-static {v0, v1, p2}, Lcom/scarlata/blind/FilmAffinity;->access$500(Landroid/content/SharedPreferences;Lcom/scarlata/blind/FilmAffinity$Film;Lorg/json/JSONObject;)V

    .line 227
    iget-object v0, p0, Lcom/scarlata/blind/FilmAffinity$4;->val$film:Lcom/scarlata/blind/FilmAffinity$Film;

    iget-object v1, p0, Lcom/scarlata/blind/FilmAffinity$4;->val$box:Landroid/widget/LinearLayout;

    invoke-static {v0, v1, p2, p1}, Lcom/scarlata/blind/FilmAffinity;->access$600(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V

    goto :goto_0

    .line 219
    :cond_1
    new-instance p2, Ljava/lang/Exception;

    const-string v0, "not a results page"

    invoke-direct {p2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 229
    :catch_0
    iget-object p2, p0, Lcom/scarlata/blind/FilmAffinity$4;->val$film:Lcom/scarlata/blind/FilmAffinity$Film;

    iget-object p0, p0, Lcom/scarlata/blind/FilmAffinity$4;->val$box:Landroid/widget/LinearLayout;

    const-string v0, "No se pudo leer FilmAffinity. T\u00f3calo para abrirla."

    invoke-static {p2, p0, p1, v0}, Lcom/scarlata/blind/FilmAffinity;->access$600(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
