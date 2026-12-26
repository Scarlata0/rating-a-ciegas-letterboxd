.class public final Lcom/scarlata/blind/Ratings;
.super Ljava/lang/Object;
.source "Ratings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/scarlata/blind/Ratings$Film;,
        Lcom/scarlata/blind/Ratings$Source;,
        Lcom/scarlata/blind/Ratings$Result;,
        Lcom/scarlata/blind/Ratings$ScoreText;
    }
.end annotation


# static fields
.field private static final DAY:J = 0x5265c00L

.field private static final ES:Ljava/util/Locale;

.field private static final FA:Ljava/lang/String; = "https://www.filmaffinity.com/es/"

.field private static final IMDB_RATINGS:Ljava/lang/String; = "https://datasets.imdbws.com/title.ratings.tsv.gz"

.field private static final MAIN:Landroid/os/Handler;

.field static final READ_FILMAFFINITY:Ljava/lang/String; = "(function(){var a=document.querySelector(\'#movie-rat-avg\');var c=document.querySelector(\'#rat-avg-container [itemprop=ratingCount]\');var m=document.documentElement.innerHTML.match(/RatingBars\\([^\\[\\]]*\\[([\\d.,\\s]+)\\]/);var v=a?parseFloat(a.getAttribute(\'content\')):0;return {found:!!document.querySelector(\'#main-title\'),scores:v?[{value:v,max:10}]:[],votes:c?parseInt(c.getAttribute(\'content\'),10):0,bars:m?m[1].split(\',\').map(Number).reverse():null}})()"

.field static final READ_METACRITIC:Ljava/lang/String; = "(function(){var e=document.querySelector(\'#__NUXT_DATA__\'),p=location.pathname.match(/^\\/(?:movie|tv)\\/[^\\/]+/);if(!e||!p)return {found:false};var d=JSON.parse(e.textContent),s=[];[[\'Metascore\',\'critic-reviews\',100],[\'Usuarios\',\'user-reviews\',10]].forEach(function(k){var x=d.find(function(o){return o&&o.positiveCount!==undefined&&d[o.url]===p[0]+\'/\'+k[1]+\'/\'});var v=x?parseFloat(d[x.score]):0;if(v)s.push({label:k[0],value:v,max:k[2]})});return {found:true,scores:s}})()"

.field static final READ_ROTTENTOMATOES:Ljava/lang/String; = "(function(){var e=document.querySelector(\'#media-scorecard-json\');if(!e)return {found:false};var c=JSON.parse(e.textContent),s=[];[[\'Tomatometer\',c.criticsScore],[\'Popcornmeter\',c.audienceScore]].forEach(function(x){var v=parseFloat(x[1]&&x[1].scorePercent);if(!isNaN(v))s.push({label:x[0],value:v,max:100,percent:true})});return {found:true,scores:s}})()"

.field private static final SOURCES:[Lcom/scarlata/blind/Ratings$Source;

.field private static final TAG:Ljava/lang/String; = "lbxr-ext"


# direct methods
.method static constructor <clinit>()V
    .locals 24

    .line 66
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/scarlata/blind/Ratings;->MAIN:Landroid/os/Handler;

    .line 67
    new-instance v0, Ljava/util/Locale;

    const-string v1, "es"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/scarlata/blind/Ratings;->ES:Ljava/util/Locale;

    const/4 v0, 0x4

    .line 99
    new-array v0, v0, [Lcom/scarlata/blind/Ratings$Source;

    new-instance v12, Lcom/scarlata/blind/Ratings$Source;

    const/4 v10, -0x1

    const v11, -0xa05720

    const-string v2, "filmaffinity"

    const-string v3, "FilmAffinity"

    const-string v4, "P480"

    const-string v5, "\\d+"

    const-string v6, "https://www.filmaffinity.com/es/film%s.html"

    const-string v7, "(function(){var a=document.querySelector(\'#movie-rat-avg\');var c=document.querySelector(\'#rat-avg-container [itemprop=ratingCount]\');var m=document.documentElement.innerHTML.match(/RatingBars\\([^\\[\\]]*\\[([\\d.,\\s]+)\\]/);var v=a?parseFloat(a.getAttribute(\'content\')):0;return {found:!!document.querySelector(\'#main-title\'),scores:v?[{value:v,max:10}]:[],votes:c?parseInt(c.getAttribute(\'content\'),10):0,bars:m?m[1].split(\',\').map(Number).reverse():null}})()"

    const-string v8, "https://www.filmaffinity.com/es/search.php?stype=title&stext=%s"

    const v9, -0xb97d4c

    move-object v1, v12

    invoke-direct/range {v1 .. v11}, Lcom/scarlata/blind/Ratings$Source;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/4 v1, 0x0

    aput-object v12, v0, v1

    new-instance v1, Lcom/scarlata/blind/Ratings$Source;

    const/high16 v22, -0x1000000

    const v23, -0xa3ae8

    const-string v14, "imdb"

    const-string v15, "IMDb"

    const-string v16, "P345"

    const-string v17, "tt\\d+"

    const-string v18, "https://www.imdb.com/title/%s/ratings/"

    const/16 v19, 0x0

    const-string v20, "https://www.imdb.com/find/?q=%s"

    const v21, -0xa3ae8

    move-object v13, v1

    invoke-direct/range {v13 .. v23}, Lcom/scarlata/blind/Ratings$Source;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/scarlata/blind/Ratings$Source;

    const/4 v12, -0x1

    const/4 v13, 0x0

    const-string v4, "rottentomatoes"

    const-string v5, "Rotten Tomatoes"

    const-string v6, "P1258"

    const-string v7, "(m|tv)/[\\w-]+"

    const-string v8, "https://www.rottentomatoes.com/%s"

    const-string v9, "(function(){var e=document.querySelector(\'#media-scorecard-json\');if(!e)return {found:false};var c=JSON.parse(e.textContent),s=[];[[\'Tomatometer\',c.criticsScore],[\'Popcornmeter\',c.audienceScore]].forEach(function(x){var v=parseFloat(x[1]&&x[1].scorePercent);if(!isNaN(v))s.push({label:x[0],value:v,max:100,percent:true})});return {found:true,scores:s}})()"

    const-string v10, "https://www.rottentomatoes.com/search?search=%s"

    const v11, -0x5cdf6

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/scarlata/blind/Ratings$Source;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/scarlata/blind/Ratings$Source;

    const/high16 v12, -0x1000000

    const-string v4, "metacritic"

    const-string v5, "Metacritic"

    const-string v6, "P1712"

    const-string v7, "(movie|tv)/[\\w!-]+"

    const-string v8, "https://www.metacritic.com/%s/"

    const-string v9, "(function(){var e=document.querySelector(\'#__NUXT_DATA__\'),p=location.pathname.match(/^\\/(?:movie|tv)\\/[^\\/]+/);if(!e||!p)return {found:false};var d=JSON.parse(e.textContent),s=[];[[\'Metascore\',\'critic-reviews\',100],[\'Usuarios\',\'user-reviews\',10]].forEach(function(k){var x=d.find(function(o){return o&&o.positiveCount!==undefined&&d[o.url]===p[0]+\'/\'+k[1]+\'/\'});var v=x?parseFloat(d[x.score]):0;if(v)s.push({label:k[0],value:v,max:k[2]})});return {found:true,scores:s}})()"

    const-string v10, "https://www.metacritic.com/search/%s/"

    const v11, -0xff3186

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/scarlata/blind/Ratings$Source;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sput-object v0, Lcom/scarlata/blind/Ratings;->SOURCES:[Lcom/scarlata/blind/Ratings$Source;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V
    .locals 0

    .line 61
    invoke-static {p0, p1, p2}, Lcom/scarlata/blind/Ratings;->waitForFilm(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 61
    invoke-static {p0, p1}, Lcom/scarlata/blind/Ratings;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000()Ljava/util/Locale;
    .locals 1

    .line 61
    sget-object v0, Lcom/scarlata/blind/Ratings;->ES:Ljava/util/Locale;

    return-object v0
.end method

.method static synthetic access$1100(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;
    .locals 0

    .line 61
    invoke-static {p0, p1, p2, p3}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
    .locals 0

    .line 61
    invoke-static {p0, p1}, Lcom/scarlata/blind/Ratings;->choose(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V

    return-void
.end method

.method static synthetic access$300(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
    .locals 0

    .line 61
    invoke-static {p0, p1}, Lcom/scarlata/blind/Ratings;->fill(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V

    return-void
.end method

.method static synthetic access$400()[Lcom/scarlata/blind/Ratings$Source;
    .locals 1

    .line 61
    sget-object v0, Lcom/scarlata/blind/Ratings;->SOURCES:[Lcom/scarlata/blind/Ratings$Source;

    return-object v0
.end method

.method static synthetic access$500(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 0

    .line 61
    invoke-static {p0, p1, p2, p3}, Lcom/scarlata/blind/Ratings;->readFilm(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 61
    invoke-static {p0, p1, p2}, Lcom/scarlata/blind/Ratings;->search(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static synthetic access$700(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 0

    .line 61
    invoke-static {p0, p1, p2, p3}, Lcom/scarlata/blind/Ratings;->unreadable(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    .line 61
    invoke-static {p0, p1, p2, p3, p4}, Lcom/scarlata/blind/Ratings;->done(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$900()Landroid/os/Handler;
    .locals 1

    .line 61
    sget-object v0, Lcom/scarlata/blind/Ratings;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method public static attach(Ljava/lang/Object;Landroid/widget/LinearLayout;)V
    .locals 5

    .line 138
    const-string v0, "lbxr-ext"

    :try_start_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    return-void

    .line 139
    :cond_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/scarlata/blind/Ratings;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 140
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 141
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v0, v2}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 142
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 143
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v3, v4}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v4, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 144
    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    invoke-static {p0, v1, v4}, Lcom/scarlata/blind/Ratings;->waitForFilm(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static cache(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 467
    const-string v0, "lbxr_ratings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 704
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 v1, 0x1

    .line 705
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 706
    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static chart(Landroid/content/Context;Lorg/json/JSONArray;I)Landroid/widget/LinearLayout;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 587
    invoke-static/range {p0 .. p0}, Lcom/scarlata/blind/Ratings;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x50

    .line 588
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    const/4 v5, 0x0

    move v6, v5

    .line 590
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v7

    const-wide/16 v8, 0x0

    if-ge v6, v7, :cond_0

    invoke-virtual {v1, v6, v8, v9}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v7

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    const/high16 v6, 0x40000000    # 2.0f

    .line 591
    invoke-static {v0, v6}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    move v7, v5

    .line 592
    :goto_1
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v7, v10, :cond_1

    .line 593
    new-instance v10, Landroid/view/View;

    invoke-direct {v10, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v11, -0xbbaa9a

    const/4 v12, 0x0

    .line 594
    invoke-static {v11, v12}, Lcom/scarlata/blind/Ratings;->rounded(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    const/16 v13, 0x8

    .line 595
    new-array v13, v13, [F

    aput v6, v13, v5

    const/4 v14, 0x1

    aput v6, v13, v14

    const/4 v14, 0x2

    aput v6, v13, v14

    const/4 v14, 0x3

    aput v6, v13, v14

    const/4 v14, 0x4

    aput v12, v13, v14

    const/4 v14, 0x5

    aput v12, v13, v14

    const/4 v14, 0x6

    aput v12, v13, v14

    const/4 v14, 0x7

    aput v12, v13, v14

    invoke-virtual {v11, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 596
    invoke-virtual {v10, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 597
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    .line 598
    invoke-static {v0, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v13

    move/from16 v14, p2

    move v15, v6

    int-to-double v5, v14

    invoke-virtual {v1, v7, v8, v9}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v16

    mul-double v5, v5, v16

    div-double/2addr v5, v3

    double-to-int v5, v5

    invoke-static {v13, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v6, 0x0

    invoke-direct {v11, v6, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 599
    invoke-static {v0, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 600
    invoke-virtual {v2, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    move v5, v6

    move v6, v15

    goto :goto_1

    :cond_1
    return-object v2
.end method

.method private static choose(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
    .locals 9

    .line 242
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 243
    new-instance v1, Ljava/util/HashSet;

    invoke-static {v0}, Lcom/scarlata/blind/Ratings;->chosen(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 244
    sget-object v2, Lcom/scarlata/blind/Ratings;->SOURCES:[Lcom/scarlata/blind/Ratings$Source;

    array-length v3, v2

    new-array v3, v3, [Ljava/lang/String;

    .line 245
    array-length v2, v2

    new-array v2, v2, [Z

    const/4 v4, 0x0

    .line 246
    :goto_0
    sget-object v5, Lcom/scarlata/blind/Ratings;->SOURCES:[Lcom/scarlata/blind/Ratings$Source;

    array-length v6, v5

    if-ge v4, v6, :cond_1

    .line 247
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v7, v5, v4

    iget-object v7, v7, Lcom/scarlata/blind/Ratings$Source;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, v5, v4

    iget-object v7, v7, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    const-string v8, "imdb"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    const-string v7, " (descarga 9 MB por semana)"

    goto :goto_1

    :cond_0
    const-string v7, ""

    :goto_1
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v4

    .line 248
    aget-object v5, v5, v4

    iget-object v5, v5, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    invoke-interface {v1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    aput-boolean v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 250
    :cond_1
    new-instance v4, Landroid/app/AlertDialog$Builder;

    const v5, 0x10302d1

    invoke-direct {v4, v0, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v5, "Notas de otras webs"

    .line 251
    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    new-instance v5, Lcom/scarlata/blind/Ratings$4;

    invoke-direct {v5, v1}, Lcom/scarlata/blind/Ratings$4;-><init>(Ljava/util/Set;)V

    .line 252
    invoke-virtual {v4, v3, v2, v5}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "Cancelar"

    const/4 v4, 0x0

    .line 258
    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/scarlata/blind/Ratings$3;

    invoke-direct {v3, v0, v1, p0, p1}, Lcom/scarlata/blind/Ratings$3;-><init>(Landroid/content/Context;Ljava/util/Set;Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V

    .line 259
    const-string p0, "Guardar"

    invoke-virtual {v2, p0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 265
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static chosen(Landroid/content/Context;)Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 214
    const-string v0, "lbxr_options"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "filmaffinity"

    .line 215
    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    const-string v1, "sources"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method private static column(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 678
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    .line 679
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private static done(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 7

    .line 472
    const-string v0, "bars"

    const-string v1, "votes"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const/4 v3, 0x0

    .line 474
    :try_start_0
    const-string v4, "at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v2, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "id"

    invoke-virtual {v4, v5, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 475
    const-string p3, "scores"

    if-nez p4, :cond_0

    move-object v4, v3

    goto :goto_0

    :cond_0
    :try_start_1
    invoke-virtual {p4, p3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    :goto_0
    if-eqz v4, :cond_1

    .line 476
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_1

    .line 477
    invoke-virtual {v2, p3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    invoke-virtual {p4, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p3, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 478
    invoke-virtual {p4, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 479
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result p4

    const/16 v1, 0xa

    if-ne p4, v1, :cond_1

    invoke-virtual {v2, v0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 483
    :catch_0
    :cond_1
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/scarlata/blind/Ratings;->cache(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p3

    .line 484
    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p4

    .line 485
    invoke-interface {p3}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result p3

    const/16 v0, 0x258

    if-le p3, v0, :cond_2

    invoke-interface {p4}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 486
    :cond_2
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/scarlata/blind/Ratings$Film;->key:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p1, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p4, p3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 487
    invoke-static {p0, p1, p2, v2, v3}, Lcom/scarlata/blind/Ratings;->render(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 699
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static draw(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 19

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    .line 507
    invoke-virtual/range {p2 .. p2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 508
    invoke-virtual/range {p2 .. p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    if-nez v2, :cond_0

    const/4 v5, 0x0

    goto :goto_0

    .line 509
    :cond_0
    const-string v5, "id"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_0
    move-object/from16 v6, p0

    invoke-virtual {v0, v6, v5}, Lcom/scarlata/blind/Ratings$Source;->link(Lcom/scarlata/blind/Ratings$Film;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 510
    new-instance v6, Lcom/scarlata/blind/Ratings$10;

    invoke-direct {v6, v3, v5}, Lcom/scarlata/blind/Ratings$10;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 519
    invoke-static {v3}, Lcom/scarlata/blind/Ratings;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v7, 0x10

    .line 520
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 521
    iget-object v8, v0, Lcom/scarlata/blind/Ratings$Source;->name:Ljava/lang/String;

    iget v9, v0, Lcom/scarlata/blind/Ratings$Source;->badgeText:I

    const/high16 v10, 0x41300000    # 11.0f

    invoke-static {v3, v8, v9, v10}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v8

    .line 522
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 523
    iget v9, v0, Lcom/scarlata/blind/Ratings$Source;->badge:I

    const/high16 v11, 0x40400000    # 3.0f

    invoke-static {v3, v11}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v11

    int-to-float v11, v11

    invoke-static {v9, v11}, Lcom/scarlata/blind/Ratings;->rounded(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v9, 0x40c00000    # 6.0f

    .line 524
    invoke-static {v3, v9}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x40000000    # 2.0f

    invoke-static {v3, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v3, v9}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v3, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v8, v11, v13, v14, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 525
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 526
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v11, v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez p4, :cond_2

    if-nez v2, :cond_1

    goto :goto_1

    .line 527
    :cond_1
    const-string v8, "scores"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v8, 0x0

    :goto_2
    if-eqz v8, :cond_3

    .line 528
    const-string v11, "votes"

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v16

    if-lez v16, :cond_3

    .line 529
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v17, Lcom/scarlata/blind/Ratings;->ES:Ljava/util/Locale;

    invoke-static/range {v17 .. v17}, Ljava/text/NumberFormat;->getIntegerInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v12

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    move-object/from16 v18, v8

    int-to-long v7, v11

    invoke-virtual {v12, v7, v8}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " votos"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const v7, -0x998878

    invoke-static {v3, v4, v7, v10}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_3

    :cond_3
    move-object/from16 v18, v8

    .line 531
    :goto_3
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 532
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v7, -0xbbaa9a

    .line 533
    invoke-virtual {v4, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 534
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f000000    # 0.5f

    invoke-static {v3, v8}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v14, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    const/4 v11, -0x1

    invoke-direct {v7, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x40a00000    # 5.0f

    .line 535
    invoke-static {v3, v8}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {v3, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v7, v13, v11, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 536
    invoke-virtual {v1, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 539
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v18, :cond_4

    const/4 v4, 0x0

    goto :goto_4

    :cond_4
    move-object v4, v6

    .line 540
    :goto_4
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-nez v18, :cond_5

    const/4 v4, 0x1

    goto :goto_5

    :cond_5
    move v4, v13

    .line 541
    :goto_5
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/high16 v4, 0x41500000    # 13.0f

    const v5, -0x665545

    if-nez v18, :cond_7

    if-eqz p4, :cond_6

    move-object/from16 v0, p4

    goto :goto_6

    .line 543
    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "Sin nota en "

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/scarlata/blind/Ratings$Source;->name:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_6
    invoke-static {v3, v0, v5, v4}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 547
    :cond_7
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v7, v18

    .line 549
    invoke-virtual {v7, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    const-string v14, "label"

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    const/high16 v8, 0x41000000    # 8.0f

    if-eqz v11, :cond_8

    .line 550
    invoke-static {v3}, Lcom/scarlata/blind/Ratings;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    move v2, v13

    .line 551
    :goto_7
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v2, v10, :cond_c

    .line 552
    invoke-virtual {v7, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 553
    invoke-static {v3}, Lcom/scarlata/blind/Ratings;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v11

    const/16 v12, 0x10

    .line 554
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 555
    invoke-static {v3, v9}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v11, v13, v13, v13, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 556
    invoke-virtual {v10, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v3, v12, v5, v4}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v12

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42c00000    # 96.0f

    invoke-static {v3, v5}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v9, -0x2

    invoke-direct {v4, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 557
    invoke-static {v3, v10}, Lcom/scarlata/blind/Ratings;->track(Landroid/content/Context;Lorg/json/JSONObject;)Landroid/widget/LinearLayout;

    move-result-object v4

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v3, v8}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-direct {v5, v13, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 558
    new-instance v4, Lcom/scarlata/blind/Ratings$ScoreText;

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {v4, v3, v10, v5}, Lcom/scarlata/blind/Ratings$ScoreText;-><init>(Landroid/content/Context;Lorg/json/JSONObject;F)V

    .line 559
    iget-object v5, v4, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    const v10, 0x800005

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 560
    iget-object v5, v4, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v3, v10}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v5, v12, v13, v13, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 561
    iget-object v5, v4, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42a80000    # 84.0f

    invoke-static {v3, v8}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v12, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 562
    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 563
    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    move v12, v10

    const/high16 v4, 0x41500000    # 13.0f

    const v5, -0x665545

    const/high16 v8, 0x41000000    # 8.0f

    const/high16 v9, 0x40c00000    # 6.0f

    goto :goto_7

    .line 566
    :cond_8
    invoke-static {v3}, Lcom/scarlata/blind/Ratings;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    const/16 v5, 0x50

    .line 567
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 568
    const-string v5, "\u2605"

    iget v8, v0, Lcom/scarlata/blind/Ratings$Source;->star:I

    invoke-static {v3, v5, v8, v10}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 569
    const-string v5, "bars"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 570
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42600000    # 56.0f

    if-eqz v2, :cond_9

    move v9, v8

    goto :goto_8

    :cond_9
    const/high16 v9, 0x41000000    # 8.0f

    :goto_8
    invoke-static {v3, v9}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v5, v13, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v9, 0x40a00000    # 5.0f

    .line 571
    invoke-static {v3, v9}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v3, v9}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v9

    if-eqz v2, :cond_a

    move v12, v13

    goto :goto_9

    :cond_a
    const/high16 v12, 0x40000000    # 2.0f

    invoke-static {v3, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v12

    :goto_9
    invoke-virtual {v5, v11, v13, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    if-eqz v2, :cond_b

    .line 572
    invoke-static {v3, v8}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v3, v2, v8}, Lcom/scarlata/blind/Ratings;->chart(Landroid/content/Context;Lorg/json/JSONArray;I)Landroid/widget/LinearLayout;

    move-result-object v2

    goto :goto_a

    :cond_b
    invoke-virtual {v7, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/scarlata/blind/Ratings;->track(Landroid/content/Context;Lorg/json/JSONObject;)Landroid/widget/LinearLayout;

    move-result-object v2

    :goto_a
    invoke-virtual {v4, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 573
    invoke-static {v3}, Lcom/scarlata/blind/Ratings;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v5, 0x1

    .line 574
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 575
    new-instance v8, Lcom/scarlata/blind/Ratings$ScoreText;

    invoke-virtual {v7, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const/high16 v9, 0x41e00000    # 28.0f

    invoke-direct {v8, v3, v7, v9}, Lcom/scarlata/blind/Ratings$ScoreText;-><init>(Landroid/content/Context;Lorg/json/JSONObject;F)V

    .line 576
    iget-object v7, v8, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 577
    iget-object v5, v8, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 578
    const-string v5, "\u2605\u2605\u2605\u2605\u2605"

    iget v0, v0, Lcom/scarlata/blind/Ratings$Source;->star:I

    invoke-static {v3, v5, v0, v10}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 579
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 580
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v0, v4

    .line 582
    :cond_c
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 583
    invoke-static {v0, v6}, Lcom/scarlata/blind/Ratings;->pressForStars(Landroid/view/View;Ljava/util/List;)V

    return-void
.end method

.method private static fill(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
    .locals 12

    .line 219
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 220
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 221
    invoke-static {v0}, Lcom/scarlata/blind/Ratings;->chosen(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    .line 222
    sget-object v2, Lcom/scarlata/blind/Ratings;->SOURCES:[Lcom/scarlata/blind/Ratings$Source;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/high16 v6, 0x41600000    # 14.0f

    if-ge v5, v3, :cond_1

    aget-object v7, v2, v5

    .line 223
    iget-object v8, v7, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    invoke-interface {v1, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    goto :goto_1

    .line 224
    :cond_0
    invoke-static {v0}, Lcom/scarlata/blind/Ratings;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 225
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/4 v11, -0x2

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 226
    invoke-static {v0, v6}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v9, v4, v6, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 227
    invoke-virtual {p0, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    invoke-static {p1, v7, v8}, Lcom/scarlata/blind/Ratings;->start(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    const v2, -0x998878

    const/high16 v3, 0x41400000    # 12.0f

    .line 230
    const-string v5, "\u2699 Notas de otras webs"

    invoke-static {v0, v5, v2, v3}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v2

    .line 231
    invoke-static {v0, v6}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v0, v5}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v2, v4, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 232
    new-instance v3, Lcom/scarlata/blind/Ratings$2;

    invoke-direct {v3, p0, p1}, Lcom/scarlata/blind/Ratings$2;-><init>(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 235
    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 236
    const-string p1, "imdb"

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const p1, -0xaa9989

    const/high16 v1, 0x41200000    # 10.0f

    .line 237
    const-string v2, "Information courtesy of IMDb (https://www.imdb.com). Used with permission."

    invoke-static {v0, v2, p1, v1}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_2
    return-void
.end method

.method static declared-synchronized imdbRating(Ljava/io/File;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/scarlata/blind/Ratings;

    monitor-enter v0

    .line 346
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x240c8400

    cmp-long v1, v1, v3

    const/high16 v2, 0x10000

    if-lez v1, :cond_5

    .line 347
    new-instance v1, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".part"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 348
    const-string v3, "https://datasets.imdbws.com/title.ratings.tsv.gz"

    invoke-static {v3}, Lcom/scarlata/blind/Ratings;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 349
    :try_start_1
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 350
    :try_start_3
    new-array v6, v2, [B

    .line 351
    :goto_0
    invoke-virtual {v4, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_0

    const/4 v8, 0x0

    invoke-virtual {v5, v6, v8, v7}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 352
    :cond_0
    invoke-virtual {v1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v6, :cond_2

    .line 353
    :try_start_4
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v4, :cond_1

    :try_start_5
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 357
    :cond_1
    :goto_1
    :try_start_6
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    goto :goto_5

    .line 352
    :cond_2
    :try_start_7
    new-instance v6, Ljava/io/IOException;

    const-string v7, "rename"

    invoke-direct {v6, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :catchall_0
    move-exception v6

    .line 349
    :try_start_8
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v5

    :try_start_9
    invoke-virtual {v6, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v6
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception v5

    if-eqz v4, :cond_3

    :try_start_a
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v4

    :try_start_b
    invoke-virtual {v5, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_3
    throw v5
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :catchall_4
    move-exception p0

    goto :goto_4

    :catch_0
    move-exception v4

    .line 354
    :try_start_c
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 355
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_1

    :cond_4
    throw v4
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 357
    :goto_4
    :try_start_d
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 358
    throw p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 360
    :cond_5
    :goto_5
    :try_start_e
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/util/zip/GZIPInputStream;

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;I)V

    const-string v5, "UTF-8"

    invoke-direct {v3, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_1
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 362
    :try_start_f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\t"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 363
    :goto_6
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 364
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    goto :goto_6

    .line 365
    :cond_6
    const-string p1, "\t"

    invoke-virtual {v2, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 366
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "value"

    const/4 v4, 0x1

    aget-object v4, p1, v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "max"

    const/16 v4, 0xa

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    .line 367
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "scores"

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v5, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "votes"

    const/4 v4, 0x2

    aget-object p1, p1, v4

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 370
    :try_start_10
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_1
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .line 367
    monitor-exit v0

    return-object p1

    .line 370
    :cond_7
    :try_start_11
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_1
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    .line 369
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :catchall_5
    move-exception p1

    .line 360
    :try_start_12
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception v1

    :try_start_13
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw p1
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_1
    .catchall {:try_start_13 .. :try_end_13} :catchall_7

    :catch_1
    move-exception p1

    .line 371
    :try_start_14
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 372
    throw p1

    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_7

    throw p0
.end method

.method private static open(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const/16 v0, 0x2710

    .line 338
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x4e20

    .line 339
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 340
    const-string v0, "User-Agent"

    const-string v1, "RatingACiegas/1.2 (Android)"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method private static pressForStars(Landroid/view/View;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/scarlata/blind/Ratings$ScoreText;",
            ">;)V"
        }
    .end annotation

    .line 652
    new-instance v0, Lcom/scarlata/blind/Ratings$11;

    invoke-direct {v0, p1}, Lcom/scarlata/blind/Ratings$11;-><init>(Ljava/util/List;)V

    .line 655
    new-instance v1, Lcom/scarlata/blind/Ratings$12;

    invoke-direct {v1, v0, p1}, Lcom/scarlata/blind/Ratings$12;-><init>(Ljava/lang/Runnable;Ljava/util/List;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static read(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lcom/scarlata/blind/Ratings$Result;)V
    .locals 8

    .line 425
    :try_start_0
    new-instance v7, Landroid/webkit/WebView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v7, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    .line 430
    new-array v2, p0, [Z

    const/4 v0, 0x0

    aput-boolean v0, v2, v0

    .line 431
    new-instance v4, Lcom/scarlata/blind/Ratings$8;

    invoke-direct {v4, v2, v7, p3}, Lcom/scarlata/blind/Ratings$8;-><init>([ZLandroid/webkit/WebView;Lcom/scarlata/blind/Ratings$Result;)V

    .line 439
    sget-object v0, Lcom/scarlata/blind/Ratings;->MAIN:Landroid/os/Handler;

    const-wide/16 v5, 0x61a8

    invoke-virtual {v0, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 440
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    const-string v1, "^www\\."

    const-string v3, ""

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 441
    invoke-virtual {v7}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 442
    invoke-virtual {v7}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/webkit/WebSettings;->setBlockNetworkImage(Z)V

    .line 443
    new-instance p0, Lcom/scarlata/blind/Ratings$9;

    move-object v0, p0

    move-object v3, p2

    move-object v5, v7

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/scarlata/blind/Ratings$9;-><init>(Ljava/lang/String;[ZLjava/lang/String;Ljava/lang/Runnable;Landroid/webkit/WebView;Lcom/scarlata/blind/Ratings$Result;)V

    invoke-virtual {v7, p0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 463
    invoke-virtual {v7, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void

    .line 427
    :catchall_0
    const-string p0, "{}"

    invoke-interface {p3, p0}, Lcom/scarlata/blind/Ratings$Result;->got(Ljava/lang/String;)V

    return-void
.end method

.method private static readFilm(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 3

    .line 379
    invoke-virtual {p1, p0, p3}, Lcom/scarlata/blind/Ratings$Source;->link(Lcom/scarlata/blind/Ratings$Film;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lcom/scarlata/blind/Ratings$Source;->reader:Ljava/lang/String;

    new-instance v2, Lcom/scarlata/blind/Ratings$6;

    invoke-direct {v2, p0, p1, p2, p3}, Lcom/scarlata/blind/Ratings$6;-><init>(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    invoke-static {p2, v0, v1, v2}, Lcom/scarlata/blind/Ratings;->read(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lcom/scarlata/blind/Ratings$Result;)V

    return-void
.end method

.method private static render(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    .line 500
    :try_start_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/scarlata/blind/Ratings;->draw(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 502
    :catchall_0
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    :goto_0
    return-void
.end method

.method static resolve(Lcom/scarlata/blind/Ratings$Film;)Lorg/json/JSONObject;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 310
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 311
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 312
    iget-object v2, p0, Lcom/scarlata/blind/Ratings$Film;->imdb:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v3, "\" }"

    if-nez v2, :cond_0

    const-string v2, "{ ?f wdt:P345 \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/scarlata/blind/Ratings$Film;->imdb:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 313
    :cond_0
    iget-object v2, p0, Lcom/scarlata/blind/Ratings$Film;->tmdb:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 314
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_1

    const-string v2, " UNION "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    :cond_1
    const-string v2, "{ ?f wdt:P4947 \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/scarlata/blind/Ratings$Film;->tmdb:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_3

    return-object v0

    .line 318
    :cond_3
    const-string p0, "SELECT DISTINCT * WHERE { { SELECT DISTINCT ?f WHERE { "

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, " } }"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 319
    sget-object p0, Lcom/scarlata/blind/Ratings;->SOURCES:[Lcom/scarlata/blind/Ratings$Source;

    array-length v3, p0

    move v4, v2

    :goto_0
    const-string v5, " }"

    if-ge v4, v3, :cond_4

    aget-object v6, p0, v4

    const-string v7, " OPTIONAL { ?f wdt:"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v6, Lcom/scarlata/blind/Ratings$Source;->property:Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " ?"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v6, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 320
    :cond_4
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "https://query.wikidata.org/sparql?format=json&query="

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "UTF-8"

    invoke-static {v1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/scarlata/blind/Ratings;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0

    .line 322
    :try_start_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    new-instance v4, Ljava/util/Scanner;

    invoke-direct {v4, v1, v3}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const-string v3, "\\A"

    invoke-virtual {v4, v3}, Ljava/util/Scanner;->useDelimiter(Ljava/lang/String;)Ljava/util/Scanner;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 323
    :try_start_2
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {v3}, Ljava/util/Scanner;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {v3}, Ljava/util/Scanner;->next()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_5
    const-string v5, "{}"

    :goto_1
    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "results"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "bindings"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    move v5, v2

    .line 324
    :goto_2
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_8

    .line 325
    sget-object v6, Lcom/scarlata/blind/Ratings;->SOURCES:[Lcom/scarlata/blind/Ratings$Source;

    array-length v7, v6

    move v8, v2

    :goto_3
    if-ge v8, v7, :cond_7

    aget-object v9, v6, v8

    .line 326
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    iget-object v11, v9, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    if-eqz v10, :cond_6

    .line 327
    iget-object v11, v9, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_6

    iget-object v9, v9, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    const-string v11, "value"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_8
    if-eqz v3, :cond_9

    .line 331
    :try_start_3
    invoke-virtual {v3}, Ljava/util/Scanner;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_9
    if-eqz v1, :cond_a

    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 332
    :cond_a
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v0

    :catchall_0
    move-exception v0

    if-eqz v3, :cond_b

    .line 322
    :try_start_5
    invoke-virtual {v3}, Ljava/util/Scanner;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v2

    :try_start_6
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_4
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz v1, :cond_c

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v1

    :try_start_8
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_5
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception v0

    .line 332
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 333
    throw v0
.end method

.method private static rounded(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 671
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 672
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 673
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private static row(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 684
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    .line 685
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private static search(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V
    .locals 3

    .line 394
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(function(titles,year){var n=function(s){return s.normalize(\'NFD\').replace(/[\\u0300-\\u036f]/g,\'\').toLowerCase().replace(/[^\\p{L}\\p{N}]+/gu,\' \').trim()};var w=titles.filter(Boolean).map(n),ids={};document.querySelectorAll(\'a[href*=\"/film\"]\').forEach(function(a){var m=a.href.match(/\\/film(\\d+)\\.html/),t=n(a.title||a.textContent);if(!m||!t||w.indexOf(t)<0)return;var c=a.closest(\'.se-it\')||a.closest(\'.movie-card, li, tr\')||a.parentElement;var y=c.textContent.match(/(?:19|20)\\d{2}/g)||[];if(year&&y.some(function(v){return Math.abs(v-year)<=1}))ids[m[1]]=1});var d=location.pathname.match(/\\/film(\\d+)\\.html/);return {found:!!document.querySelector(\'form[action*=\"search.php\"]\'),ids:d?[d[1]]:Object.keys(ids)}})("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iget-object v2, p0, Lcom/scarlata/blind/Ratings$Film;->title:Ljava/lang/String;

    .line 404
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v1

    iget-object v2, p0, Lcom/scarlata/blind/Ratings$Film;->original:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/scarlata/blind/Ratings$Film;->year:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 405
    invoke-virtual {p1, p0, v1}, Lcom/scarlata/blind/Ratings$Source;->link(Lcom/scarlata/blind/Ratings$Film;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/scarlata/blind/Ratings$7;

    invoke-direct {v2, p0, p1, p2}, Lcom/scarlata/blind/Ratings$7;-><init>(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V

    invoke-static {p2, v1, v0, v2}, Lcom/scarlata/blind/Ratings;->read(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lcom/scarlata/blind/Ratings$Result;)V

    return-void
.end method

.method private static start(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V
    .locals 7

    .line 271
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 273
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/scarlata/blind/Ratings;->cache(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/scarlata/blind/Ratings$Film;->key:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "{}"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 274
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-string v5, "at"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-string v5, "scores"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    const-wide/32 v5, 0x240c8400

    goto :goto_0

    :cond_0
    const-wide/32 v5, 0x5265c00

    :goto_0
    cmp-long v3, v3, v5

    if-gez v3, :cond_1

    .line 275
    invoke-static {p0, p1, p2, v2, v1}, Lcom/scarlata/blind/Ratings;->render(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 280
    :catch_0
    :cond_1
    const-string v2, "Buscando la nota\u2026"

    invoke-static {p0, p1, p2, v1, v2}, Lcom/scarlata/blind/Ratings;->render(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 281
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/scarlata/blind/Ratings$5;

    invoke-direct {v2, p0, p1, v0, p2}, Lcom/scarlata/blind/Ratings$5;-><init>(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 305
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;
    .locals 1

    .line 690
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 691
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 692
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 693
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p0, 0x0

    .line 694
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private static track(Landroid/content/Context;Lorg/json/JSONObject;)Landroid/widget/LinearLayout;
    .locals 7

    .line 607
    invoke-static {p0}, Lcom/scarlata/blind/Ratings;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    .line 608
    invoke-static {p0, v1}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const v3, -0xd3cbc0

    invoke-static {v3, v2}, Lcom/scarlata/blind/Ratings;->rounded(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 609
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 610
    invoke-static {p0, v1}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    const v3, -0xaa9989

    invoke-static {v3, v1}, Lcom/scarlata/blind/Ratings;->rounded(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 611
    const-string v1, "value"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    const-string v1, "max"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    div-double/2addr v3, v5

    double-to-float p1, v3

    .line 612
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x1

    invoke-direct {v1, v3, v4, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 613
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p1

    invoke-direct {p0, v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private static unreadable(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 2

    .line 491
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 492
    :try_start_0
    const-string v1, "id"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 493
    :catch_0
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "No se pudo leer "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/scarlata/blind/Ratings$Source;->name:Ljava/lang/String;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ". T\u00f3calo para abrirla."

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p1, p2, v0, p3}, Lcom/scarlata/blind/Ratings;->render(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method private static waitForFilm(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V
    .locals 7

    .line 154
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x0

    if-ge v2, v1, :cond_2

    aget-object v4, v0, v2

    .line 155
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "getModel"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    array-length v5, v5

    const/4 v6, 0x1

    if-gt v5, v6, :cond_1

    .line 156
    invoke-virtual {v4, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 157
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    array-length v0, v0

    if-nez v0, :cond_0

    invoke-virtual {v4, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_1

    :cond_0
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v4, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    move-object v3, v0

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 161
    :cond_2
    :goto_2
    const-string v0, "getFilm"

    invoke-static {v3, v0}, Lcom/scarlata/blind/Ratings;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getValue"

    invoke-static {v0, v1}, Lcom/scarlata/blind/Ratings;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 163
    new-instance p0, Lcom/scarlata/blind/Ratings$Film;

    invoke-direct {p0, v0}, Lcom/scarlata/blind/Ratings$Film;-><init>(Ljava/lang/Object;)V

    invoke-static {p1, p0}, Lcom/scarlata/blind/Ratings;->fill(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :cond_3
    const/16 v0, 0x14

    if-ge p2, v0, :cond_4

    .line 170
    sget-object v0, Lcom/scarlata/blind/Ratings;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/scarlata/blind/Ratings$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/scarlata/blind/Ratings$1;-><init>(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V

    const-wide/16 p0, 0x1f4

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :catchall_0
    :cond_4
    return-void
.end method
