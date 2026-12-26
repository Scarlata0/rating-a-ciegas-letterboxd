.class final Lcom/scarlata/blind/Ratings$Film;
.super Ljava/lang/Object;
.source "Ratings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/scarlata/blind/Ratings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Film"
.end annotation


# instance fields
.field private ids:Lorg/json/JSONObject;

.field imdb:Ljava/lang/String;

.field key:Ljava/lang/String;

.field original:Ljava/lang/String;

.field title:Ljava/lang/String;

.field tmdb:Ljava/lang/String;

.field year:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 185
    const-string v0, ""

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->key:Ljava/lang/String;

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->imdb:Ljava/lang/String;

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->tmdb:Ljava/lang/String;

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->title:Ljava/lang/String;

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->original:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 185
    const-string v0, ""

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->key:Ljava/lang/String;

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->imdb:Ljava/lang/String;

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->tmdb:Ljava/lang/String;

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->title:Ljava/lang/String;

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->original:Ljava/lang/String;

    .line 192
    const-string v0, "getId"

    invoke-static {p1, v0}, Lcom/scarlata/blind/Ratings;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->key:Ljava/lang/String;

    .line 193
    const-string v0, "getName"

    invoke-static {p1, v0}, Lcom/scarlata/blind/Ratings;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->title:Ljava/lang/String;

    .line 194
    const-string v0, "getOriginalName"

    invoke-static {p1, v0}, Lcom/scarlata/blind/Ratings;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 195
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->original:Ljava/lang/String;

    .line 196
    :cond_0
    const-string v0, "getReleaseYear"

    invoke-static {p1, v0}, Lcom/scarlata/blind/Ratings;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 197
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iput v0, p0, Lcom/scarlata/blind/Ratings$Film;->year:I

    .line 198
    :cond_1
    const-string v0, "getLinks"

    invoke-static {p1, v0}, Lcom/scarlata/blind/Ratings;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 199
    instance-of v0, p1, Ljava/util/List;

    if-eqz v0, :cond_4

    .line 200
    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 201
    const-string v1, "getUrl"

    invoke-static {v0, v1}, Lcom/scarlata/blind/Ratings;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 202
    const-string v1, "imdb\\.com/title/(tt\\d+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 203
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/scarlata/blind/Ratings$Film;->imdb:Ljava/lang/String;

    .line 204
    :cond_3
    const-string v1, "themoviedb\\.org/movie/(\\d+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 205
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->tmdb:Ljava/lang/String;

    goto :goto_0

    :cond_4
    return-void
.end method


# virtual methods
.method declared-synchronized idOn(Lcom/scarlata/blind/Ratings$Source;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 212
    :try_start_0
    iget-object v0, p1, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    const-string v1, "imdb"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->imdb:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p1, p0, Lcom/scarlata/blind/Ratings$Film;->imdb:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 213
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->ids:Lorg/json/JSONObject;

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/scarlata/blind/Ratings;->resolve(Lcom/scarlata/blind/Ratings$Film;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->ids:Lorg/json/JSONObject;

    .line 214
    :cond_1
    iget-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->ids:Lorg/json/JSONObject;

    iget-object v1, p1, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 215
    iget-object p1, p1, Lcom/scarlata/blind/Ratings$Source;->idPattern:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
