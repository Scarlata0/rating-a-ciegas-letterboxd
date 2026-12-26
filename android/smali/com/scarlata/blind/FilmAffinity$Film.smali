.class final Lcom/scarlata/blind/FilmAffinity$Film;
.super Ljava/lang/Object;
.source "FilmAffinity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/scarlata/blind/FilmAffinity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Film"
.end annotation


# instance fields
.field imdb:Ljava/lang/String;

.field key:Ljava/lang/String;

.field original:Ljava/lang/String;

.field title:Ljava/lang/String;

.field tmdb:Ljava/lang/String;

.field year:I


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    const-string v0, ""

    iput-object v0, p0, Lcom/scarlata/blind/FilmAffinity$Film;->key:Ljava/lang/String;

    iput-object v0, p0, Lcom/scarlata/blind/FilmAffinity$Film;->imdb:Ljava/lang/String;

    iput-object v0, p0, Lcom/scarlata/blind/FilmAffinity$Film;->tmdb:Ljava/lang/String;

    iput-object v0, p0, Lcom/scarlata/blind/FilmAffinity$Film;->title:Ljava/lang/String;

    iput-object v0, p0, Lcom/scarlata/blind/FilmAffinity$Film;->original:Ljava/lang/String;

    .line 107
    const-string v0, "getId"

    invoke-static {p1, v0}, Lcom/scarlata/blind/FilmAffinity;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/scarlata/blind/FilmAffinity$Film;->key:Ljava/lang/String;

    .line 108
    const-string v0, "getName"

    invoke-static {p1, v0}, Lcom/scarlata/blind/FilmAffinity;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/scarlata/blind/FilmAffinity$Film;->title:Ljava/lang/String;

    .line 109
    const-string v0, "getOriginalName"

    invoke-static {p1, v0}, Lcom/scarlata/blind/FilmAffinity;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/scarlata/blind/FilmAffinity$Film;->original:Ljava/lang/String;

    .line 111
    :cond_0
    const-string v0, "getReleaseYear"

    invoke-static {p1, v0}, Lcom/scarlata/blind/FilmAffinity;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 112
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iput v0, p0, Lcom/scarlata/blind/FilmAffinity$Film;->year:I

    .line 113
    :cond_1
    const-string v0, "getLinks"

    invoke-static {p1, v0}, Lcom/scarlata/blind/FilmAffinity;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 114
    instance-of v0, p1, Ljava/util/List;

    if-eqz v0, :cond_4

    .line 115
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

    .line 116
    const-string v1, "getUrl"

    invoke-static {v0, v1}, Lcom/scarlata/blind/FilmAffinity;->access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 117
    const-string v1, "imdb\\.com/title/(tt\\d+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 118
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/scarlata/blind/FilmAffinity$Film;->imdb:Ljava/lang/String;

    .line 119
    :cond_3
    const-string v1, "themoviedb\\.org/movie/(\\d+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 120
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/scarlata/blind/FilmAffinity$Film;->tmdb:Ljava/lang/String;

    goto :goto_0

    :cond_4
    return-void
.end method
