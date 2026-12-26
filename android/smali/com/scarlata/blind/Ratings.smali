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

.field private static final EXTRA_LIGHT:Ljava/lang/String; = "graphik_app_extra_light"

.field private static final FA:Ljava/lang/String; = "https://www.filmaffinity.com/es/"

.field private static final IMDB_API:Ljava/lang/String; = "https://api.graphql.imdb.com/"

.field private static final IMDB_RATINGS:Ljava/lang/String; = "https://datasets.imdbws.com/title.ratings.tsv.gz"

.field private static final MAIN:Landroid/os/Handler;

.field static final READ_FILMAFFINITY:Ljava/lang/String; = "(function(){var a=document.querySelector(\'#movie-rat-avg\');var c=document.querySelector(\'#rat-avg-container [itemprop=ratingCount]\');var m=document.documentElement.innerHTML.match(/RatingBars\\([^\\[\\]]*\\[([\\d.,\\s]+)\\]/);var v=a?parseFloat(a.getAttribute(\'content\')):0;return {found:!!document.querySelector(\'#main-title\'),scores:v?[{value:v,max:10}]:[],votes:c?parseInt(c.getAttribute(\'content\'),10):0,bars:m?m[1].split(\',\').map(Number).reverse():null}})()"

.field static final READ_METACRITIC:Ljava/lang/String; = "(function(){var e=document.querySelector(\'#__NUXT_DATA__\'),p=location.pathname.match(/^\\/(?:movie|tv)\\/[^\\/]+/);if(!e||!p)return {found:false};var d=JSON.parse(e.textContent),s=[];[[\'Metascore\',\'critic-reviews\',100],[\'Usuarios\',\'user-reviews\',10]].forEach(function(k){var x=d.find(function(o){return o&&o.positiveCount!==undefined&&d[o.url]===p[0]+\'/\'+k[1]+\'/\'});var v=x?parseFloat(d[x.score]):0;if(v)s.push({label:k[0],value:v,max:k[2]})});return {found:true,scores:s}})()"

.field static final READ_ROTTENTOMATOES:Ljava/lang/String; = "(function(){var e=document.querySelector(\'#media-scorecard-json\');if(!e)return {found:false};var c=JSON.parse(e.textContent),s=[];[[\'Tomatometer\',c.criticsScore],[\'Popcornmeter\',c.audienceScore]].forEach(function(x){var v=parseFloat(x[1]&&x[1].scorePercent);if(!isNaN(v))s.push({label:x[0],value:v,max:100,percent:true})});return {found:true,scores:s}})()"

.field private static final REGULAR:Ljava/lang/String; = "graphik_app_regular"

.field private static final SEMIBOLD:Ljava/lang/String; = "graphik_app_semibold"

.field private static final SOURCES:[Lcom/scarlata/blind/Ratings$Source;

.field private static final STAR:I = 0xb

.field private static final TAG:Ljava/lang/String; = "lbxr-ext"


# direct methods
.method static constructor <clinit>()V
    .locals 24

    .line 70
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/scarlata/blind/Ratings;->MAIN:Landroid/os/Handler;

    .line 71
    new-instance v0, Ljava/util/Locale;

    const-string v1, "es"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/scarlata/blind/Ratings;->ES:Ljava/util/Locale;

    const/4 v0, 0x4

    .line 107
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

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V
    .locals 0

    .line 64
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

    .line 64
    invoke-static {p0, p1}, Lcom/scarlata/blind/Ratings;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000()Landroid/os/Handler;
    .locals 1

    .line 64
    sget-object v0, Lcom/scarlata/blind/Ratings;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1100()Ljava/util/Locale;
    .locals 1

    .line 64
    sget-object v0, Lcom/scarlata/blind/Ratings;->ES:Ljava/util/Locale;

    return-object v0
.end method

.method static synthetic access$1200(Landroid/content/Context;Ljava/lang/String;IFLjava/lang/String;)Landroid/widget/TextView;
    .locals 0

    .line 64
    invoke-static {p0, p1, p2, p3, p4}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IFLjava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
    .locals 0

    .line 64
    invoke-static {p0, p1}, Lcom/scarlata/blind/Ratings;->choose(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V

    return-void
.end method

.method static synthetic access$300(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
    .locals 0

    .line 64
    invoke-static {p0, p1}, Lcom/scarlata/blind/Ratings;->fill(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V

    return-void
.end method

.method static synthetic access$400()[Lcom/scarlata/blind/Ratings$Source;
    .locals 1

    .line 64
    sget-object v0, Lcom/scarlata/blind/Ratings;->SOURCES:[Lcom/scarlata/blind/Ratings$Source;

    return-object v0
.end method

.method static synthetic access$500(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 64
    invoke-static {p0, p1}, Lcom/scarlata/blind/Ratings;->imdbRating(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 0

    .line 64
    invoke-static {p0, p1, p2, p3}, Lcom/scarlata/blind/Ratings;->readFilm(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 64
    invoke-static {p0, p1, p2}, Lcom/scarlata/blind/Ratings;->search(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static synthetic access$800(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 0

    .line 64
    invoke-static {p0, p1, p2, p3}, Lcom/scarlata/blind/Ratings;->unreadable(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    .line 64
    invoke-static {p0, p1, p2, p3, p4}, Lcom/scarlata/blind/Ratings;->done(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static attach(Ljava/lang/Object;Landroid/widget/LinearLayout;)V
    .locals 5

    .line 146
    const-string v0, "lbxr-ext"

    :try_start_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    return-void

    .line 147
    :cond_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/scarlata/blind/Ratings;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 148
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 149
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v0, v2}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 150
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 151
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v3, v4}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v4, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 152
    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    invoke-static {p0, v1, v4}, Lcom/scarlata/blind/Ratings;->waitForFilm(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static cache(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 535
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

    .line 826
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 v1, 0x1

    .line 827
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 828
    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static chart(Landroid/content/Context;Lorg/json/JSONArray;I)Landroid/widget/LinearLayout;
    .locals 13

    .line 703
    invoke-static {p0}, Lcom/scarlata/blind/Ratings;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x50

    .line 704
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    const/4 v3, 0x0

    move v4, v3

    .line 706
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v5

    const-wide/16 v6, 0x0

    if-ge v4, v5, :cond_0

    invoke-virtual {p1, v4, v6, v7}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v5

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    move v4, v3

    .line 707
    :goto_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 708
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v8, -0xbbaa9a

    .line 709
    invoke-virtual {v5, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 710
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    int-to-double v9, p2

    .line 711
    invoke-virtual {p1, v4, v6, v7}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v11

    mul-double/2addr v9, v11

    div-double/2addr v9, v1

    double-to-int v9, v9

    const/4 v10, 0x1

    invoke-static {v10, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v3, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v4, :cond_1

    .line 712
    invoke-static {p0, v10}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 713
    :cond_1
    invoke-virtual {v0, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    return-object v0
.end method

.method private static choose(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
    .locals 7

    .line 247
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 248
    new-instance v1, Ljava/util/HashSet;

    invoke-static {v0}, Lcom/scarlata/blind/Ratings;->chosen(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 249
    sget-object v2, Lcom/scarlata/blind/Ratings;->SOURCES:[Lcom/scarlata/blind/Ratings$Source;

    array-length v3, v2

    new-array v3, v3, [Ljava/lang/String;

    .line 250
    array-length v2, v2

    new-array v2, v2, [Z

    const/4 v4, 0x0

    .line 251
    :goto_0
    sget-object v5, Lcom/scarlata/blind/Ratings;->SOURCES:[Lcom/scarlata/blind/Ratings$Source;

    array-length v6, v5

    if-ge v4, v6, :cond_0

    .line 252
    aget-object v6, v5, v4

    iget-object v6, v6, Lcom/scarlata/blind/Ratings$Source;->name:Ljava/lang/String;

    aput-object v6, v3, v4

    .line 253
    aget-object v5, v5, v4

    iget-object v5, v5, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    invoke-interface {v1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    aput-boolean v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 255
    :cond_0
    new-instance v4, Landroid/app/AlertDialog$Builder;

    const v5, 0x10302d1

    invoke-direct {v4, v0, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v5, "Notas de otras webs"

    .line 256
    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    new-instance v5, Lcom/scarlata/blind/Ratings$4;

    invoke-direct {v5, v1}, Lcom/scarlata/blind/Ratings$4;-><init>(Ljava/util/Set;)V

    .line 257
    invoke-virtual {v4, v3, v2, v5}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "Cancelar"

    const/4 v4, 0x0

    .line 263
    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/scarlata/blind/Ratings$3;

    invoke-direct {v3, v0, v1, p0, p1}, Lcom/scarlata/blind/Ratings$3;-><init>(Landroid/content/Context;Ljava/util/Set;Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V

    .line 264
    const-string p0, "Guardar"

    invoke-virtual {v2, p0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 270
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

    .line 222
    const-string v0, "lbxr_options"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "filmaffinity"

    .line 223
    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    const-string v1, "sources"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method private static column(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 785
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    .line 786
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method static desktop(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 531
    const-string v0, " Mobile "

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static done(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 7

    .line 540
    const-string v0, "bars"

    const-string v1, "votes"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const/4 v3, 0x0

    .line 542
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

    .line 543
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

    .line 544
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_1

    .line 545
    invoke-virtual {v2, p3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    invoke-virtual {p4, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p3, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 546
    invoke-virtual {p4, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 547
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result p4

    const/16 v1, 0xa

    if-ne p4, v1, :cond_1

    invoke-virtual {v2, v0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 551
    :catch_0
    :cond_1
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/scarlata/blind/Ratings;->cache(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p3

    .line 552
    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p4

    .line 553
    invoke-interface {p3}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result p3

    const/16 v0, 0x258

    if-le p3, v0, :cond_2

    invoke-interface {p4}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 554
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

    .line 555
    invoke-static {p0, p1, p2, v2, v3}, Lcom/scarlata/blind/Ratings;->render(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 821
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
    .locals 22

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    .line 575
    invoke-virtual/range {p2 .. p2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 576
    invoke-virtual/range {p2 .. p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    if-nez v2, :cond_0

    const/4 v5, 0x0

    goto :goto_0

    .line 577
    :cond_0
    const-string v5, "id"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_0
    move-object/from16 v6, p0

    invoke-virtual {v0, v6, v5}, Lcom/scarlata/blind/Ratings$Source;->link(Lcom/scarlata/blind/Ratings$Film;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 578
    new-instance v6, Lcom/scarlata/blind/Ratings$10;

    invoke-direct {v6, v3, v5}, Lcom/scarlata/blind/Ratings$10;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 587
    invoke-static {v3}, Lcom/scarlata/blind/Ratings;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    const/16 v7, 0x10

    .line 588
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 589
    iget-object v8, v0, Lcom/scarlata/blind/Ratings$Source;->name:Ljava/lang/String;

    iget v9, v0, Lcom/scarlata/blind/Ratings$Source;->badgeText:I

    const-string v10, "graphik_app_semibold"

    const/high16 v11, 0x41300000    # 11.0f

    invoke-static {v3, v8, v9, v11, v10}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IFLjava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    .line 590
    iget v9, v0, Lcom/scarlata/blind/Ratings$Source;->badge:I

    const/high16 v10, 0x40400000    # 3.0f

    invoke-static {v3, v10}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    invoke-static {v9, v10}, Lcom/scarlata/blind/Ratings;->rounded(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v9, 0x40c00000    # 6.0f

    .line 591
    invoke-static {v3, v9}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v12, 0x40000000    # 2.0f

    invoke-static {v3, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v3, v9}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v3, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v8, v10, v13, v14, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 592
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 593
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v10, v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez p4, :cond_2

    if-nez v2, :cond_1

    goto :goto_1

    .line 594
    :cond_1
    const-string v8, "scores"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v8, 0x0

    :goto_2
    const/high16 v10, 0x41400000    # 12.0f

    .line 595
    const-string v4, "graphik_app_regular"

    if-eqz v8, :cond_3

    const-string v12, "votes"

    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v16

    if-lez v16, :cond_3

    .line 596
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v17, Lcom/scarlata/blind/Ratings;->ES:Ljava/util/Locale;

    invoke-static/range {v17 .. v17}, Ljava/text/NumberFormat;->getIntegerInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v15

    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v12

    move-object/from16 v18, v8

    int-to-long v7, v12

    invoke-virtual {v15, v7, v8}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " votos"

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const v8, -0x998878

    invoke-static {v3, v7, v8, v10, v4}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IFLjava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_3

    :cond_3
    move-object/from16 v18, v8

    .line 598
    :goto_3
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 599
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v8, -0xbbaa9a

    .line 600
    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 601
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f000000    # 0.5f

    invoke-static {v3, v11}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v14, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    const/4 v12, -0x1

    invoke-direct {v8, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x40a00000    # 5.0f

    .line 602
    invoke-static {v3, v11}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v15, 0x41200000    # 10.0f

    invoke-static {v3, v15}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v8, v13, v11, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 603
    invoke-virtual {v1, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 606
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v18, :cond_4

    const/4 v6, 0x0

    .line 607
    :cond_4
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-nez v18, :cond_5

    move v5, v14

    goto :goto_4

    :cond_5
    move v5, v13

    .line 608
    :goto_4
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const v5, -0x665545

    const/high16 v6, 0x41600000    # 14.0f

    if-nez v18, :cond_7

    if-eqz p4, :cond_6

    move-object/from16 v0, p4

    goto :goto_5

    .line 610
    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v7, "Sin nota en "

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/scarlata/blind/Ratings$Source;->name:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_5
    invoke-static {v3, v0, v5, v6, v4}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IFLjava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 614
    :cond_7
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v8, v18

    .line 616
    invoke-virtual {v8, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    const-string v12, "label"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    const-string v15, "bars"

    if-eqz v11, :cond_9

    .line 617
    invoke-static {v3}, Lcom/scarlata/blind/Ratings;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v11

    .line 619
    const-string v14, "Popcornmeter"

    invoke-static {v3, v14, v13, v6, v4}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IFLjava/lang/String;)Landroid/widget/TextView;

    move-result-object v18

    .line 620
    invoke-virtual/range {v18 .. v18}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-virtual {v5, v14}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    float-to-int v5, v5

    invoke-static {v3, v10}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v10

    add-int/2addr v5, v10

    move v10, v13

    .line 621
    :goto_6
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v10, v14, :cond_8

    .line 622
    invoke-virtual {v8, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 623
    invoke-static {v3}, Lcom/scarlata/blind/Ratings;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    const/16 v13, 0x10

    .line 624
    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 625
    invoke-static {v3, v9}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v13

    const/4 v9, 0x0

    invoke-virtual {v6, v9, v9, v9, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 626
    invoke-virtual {v14, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v19, v12

    const v9, -0x665545

    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {v3, v13, v9, v12, v4}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IFLjava/lang/String;)Landroid/widget/TextView;

    move-result-object v13

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v9, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 627
    invoke-static {v3, v14}, Lcom/scarlata/blind/Ratings;->track(Landroid/content/Context;Lorg/json/JSONObject;)Landroid/widget/LinearLayout;

    move-result-object v9

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 p0, v5

    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v3, v13}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v5

    move-object/from16 v21, v4

    const/4 v4, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v12, v4, v5, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 628
    new-instance v4, Lcom/scarlata/blind/Ratings$ScoreText;

    invoke-direct {v4, v3, v14}, Lcom/scarlata/blind/Ratings$ScoreText;-><init>(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 629
    iget-object v5, v4, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    const v9, 0x800005

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 630
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x41300000    # 11.0f

    invoke-static {v3, v9}, Lcom/scarlata/blind/Ratings;->sp(Landroid/content/Context;F)I

    move-result v12

    const/4 v9, 0x5

    mul-int/2addr v12, v9

    const/4 v9, -0x2

    invoke-direct {v5, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v9, 0x41000000    # 8.0f

    .line 631
    invoke-static {v3, v9}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 632
    iget-object v9, v4, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    invoke-virtual {v6, v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 633
    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 634
    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v10, v10, 0x1

    move/from16 v5, p0

    move-object/from16 v12, v19

    move-object/from16 v4, v21

    const/high16 v6, 0x41600000    # 14.0f

    const/high16 v9, 0x40c00000    # 6.0f

    const/4 v13, 0x0

    goto/16 :goto_6

    :cond_8
    move-object/from16 v21, v4

    goto/16 :goto_a

    :cond_9
    move-object/from16 v21, v4

    .line 637
    invoke-static {v3}, Lcom/scarlata/blind/Ratings;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v11

    const/16 v4, 0x50

    .line 638
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 640
    invoke-static/range {p2 .. p2}, Lcom/scarlata/blind/Ratings;->letterboxdStar(Landroid/view/View;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 641
    iget v5, v0, Lcom/scarlata/blind/Ratings$Source;->star:I

    const/4 v6, 0x1

    invoke-static {v3, v4, v5, v6}, Lcom/scarlata/blind/Ratings;->stars(Landroid/content/Context;Landroid/graphics/drawable/Drawable;II)Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 642
    invoke-virtual {v2, v15}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 643
    invoke-static {v3}, Lcom/scarlata/blind/Ratings;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 644
    new-instance v10, Lcom/scarlata/blind/Ratings$ScoreText;

    const/4 v12, 0x0

    invoke-virtual {v8, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    invoke-direct {v10, v3, v13}, Lcom/scarlata/blind/Ratings$ScoreText;-><init>(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 645
    iget-object v12, v10, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    invoke-virtual {v12, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 646
    iget-object v12, v10, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    invoke-virtual {v12, v6}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 647
    iget-object v6, v10, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    const/high16 v12, 0x41c00000    # 24.0f

    invoke-static {v3, v12}, Lcom/scarlata/blind/Ratings;->sp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setLineHeight(I)V

    .line 648
    iget-object v6, v10, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    const/high16 v12, 0x40800000    # 4.0f

    invoke-static {v3, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v3, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v14

    const/4 v12, 0x0

    invoke-virtual {v6, v12, v13, v12, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 649
    iget-object v6, v10, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/4 v14, -0x1

    invoke-direct {v13, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 650
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x40800000    # 4.0f

    .line 651
    invoke-static {v3, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v6, v13, v12, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 652
    iget v12, v0, Lcom/scarlata/blind/Ratings$Source;->star:I

    const/4 v14, 0x5

    invoke-static {v3, v4, v12, v14}, Lcom/scarlata/blind/Ratings;->stars(Landroid/content/Context;Landroid/graphics/drawable/Drawable;II)Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v9, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 653
    invoke-virtual {v9, v13, v13}, Landroid/widget/LinearLayout;->measure(II)V

    .line 654
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v4

    .line 655
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v5, :cond_a

    move v14, v4

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v12, 0x41000000    # 8.0f

    goto :goto_7

    :cond_a
    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v3, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v14

    const/high16 v2, 0x3f800000    # 1.0f

    :goto_7
    invoke-direct {v6, v13, v14, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 656
    invoke-static {v3, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v3, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v14

    if-eqz v5, :cond_b

    move v12, v13

    goto :goto_8

    :cond_b
    const/high16 v12, 0x40000000    # 2.0f

    invoke-static {v3, v12}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v20

    move/from16 v12, v20

    :goto_8
    invoke-virtual {v6, v2, v13, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    if-eqz v5, :cond_c

    .line 657
    invoke-static {v3, v5, v4}, Lcom/scarlata/blind/Ratings;->chart(Landroid/content/Context;Lorg/json/JSONArray;I)Landroid/widget/LinearLayout;

    move-result-object v2

    goto :goto_9

    :cond_c
    invoke-virtual {v8, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/scarlata/blind/Ratings;->track(Landroid/content/Context;Lorg/json/JSONObject;)Landroid/widget/LinearLayout;

    move-result-object v2

    :goto_9
    invoke-virtual {v11, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 658
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41300000    # 11.0f

    invoke-static {v3, v4}, Lcom/scarlata/blind/Ratings;->sp(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x5

    mul-int/2addr v4, v5

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 659
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 661
    :goto_a
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 662
    invoke-static {v11, v7}, Lcom/scarlata/blind/Ratings;->pressForStars(Landroid/view/View;Ljava/util/List;)V

    .line 663
    iget-object v0, v0, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    const-string v2, "imdb"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    move-object/from16 v0, p3

    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 665
    const-string v0, "Information courtesy of IMDb (https://www.imdb.com). Used with permission."

    const v2, -0xaa9989

    move-object/from16 v5, v21

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v0, v2, v4, v5}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IFLjava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v2, 0x41000000    # 8.0f

    .line 666
    invoke-static {v3, v2}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 667
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_d
    return-void
.end method

.method private static fill(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
    .locals 12

    .line 227
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 228
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 229
    invoke-static {v0}, Lcom/scarlata/blind/Ratings;->chosen(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    .line 230
    sget-object v2, Lcom/scarlata/blind/Ratings;->SOURCES:[Lcom/scarlata/blind/Ratings$Source;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/high16 v6, 0x41600000    # 14.0f

    if-ge v5, v3, :cond_1

    aget-object v7, v2, v5

    .line 231
    iget-object v8, v7, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    invoke-interface {v1, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    goto :goto_1

    .line 232
    :cond_0
    invoke-static {v0}, Lcom/scarlata/blind/Ratings;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 233
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/4 v11, -0x2

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 234
    invoke-static {v0, v6}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v9, v4, v6, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 235
    invoke-virtual {p0, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    invoke-static {p1, v7, v8}, Lcom/scarlata/blind/Ratings;->start(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    const/high16 v1, 0x41400000    # 12.0f

    .line 238
    const-string v2, "graphik_app_regular"

    const-string v3, "\u2699 Notas de otras webs"

    const v5, -0x998878

    invoke-static {v0, v3, v5, v1, v2}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IFLjava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 239
    invoke-static {v0, v6}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v0, v3}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v1, v4, v2, v4, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 240
    new-instance v0, Lcom/scarlata/blind/Ratings$2;

    invoke-direct {v0, p0, p1}, Lcom/scarlata/blind/Ratings$2;-><init>(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 243
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static font(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;
    .locals 3

    .line 809
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "font"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getFont(I)Landroid/graphics/Typeface;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 811
    :catch_0
    const-string p0, "graphik_app_semibold"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    return-object p0

    .line 812
    :cond_0
    const-string p0, "graphik_app_extra_light"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "sans-serif-light"

    goto :goto_0

    :cond_1
    const-string p0, "sans-serif"

    :goto_0
    const/4 p1, 0x0

    invoke-static {p0, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method static imdbFromApi(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 364
    const-string v0, "voteCount"

    const-string v1, "UTF-8"

    .line 366
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "query"

    const-string v4, "query ($id: ID!) { title(id: $id) { ratingsSummary { aggregateRating voteCount } aggregateRatingsBreakdown { histogram { histogramValues { rating voteCount } } } } }"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "id"

    invoke-virtual {v3, v4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v3, "variables"

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    .line 367
    const-string v2, "https://api.graphql.imdb.com/"

    invoke-static {v2}, Lcom/scarlata/blind/Ratings;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v2

    const/4 v3, 0x1

    .line 369
    :try_start_0
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 370
    const-string v4, "Content-Type"

    const-string v5, "application/json"

    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    const-string v4, "x-imdb-client-name"

    const-string v5, "blind-rating-for-letterboxd"

    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 373
    :try_start_1
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-eqz v4, :cond_0

    .line 374
    :try_start_2
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 376
    :cond_0
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    :try_start_3
    new-instance v4, Ljava/util/Scanner;

    invoke-direct {v4, p0, v1}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const-string v1, "\\A"

    invoke-virtual {v4, v1}, Ljava/util/Scanner;->useDelimiter(Ljava/lang/String;)Ljava/util/Scanner;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 377
    :try_start_4
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {v1}, Ljava/util/Scanner;->next()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "data"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "title"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v1, :cond_1

    .line 378
    :try_start_5
    invoke-virtual {v1}, Ljava/util/Scanner;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :cond_1
    if-eqz p0, :cond_2

    :try_start_6
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 379
    :cond_2
    const-string p0, "ratingsSummary"

    invoke-virtual {v4, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-wide/16 v5, 0x0

    if-nez p0, :cond_3

    move-wide v7, v5

    goto :goto_0

    .line 380
    :cond_3
    const-string v1, "aggregateRating"

    invoke-virtual {p0, v1, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    :goto_0
    cmpl-double v1, v7, v5

    const/4 v5, 0x0

    if-gtz v1, :cond_4

    .line 398
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v5

    .line 382
    :cond_4
    :try_start_7
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {v7, v8, p0}, Lcom/scarlata/blind/Ratings;->imdbScore(DI)Lorg/json/JSONObject;

    move-result-object p0

    .line 383
    const-string v1, "aggregateRatingsBreakdown"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_5

    move-object v1, v5

    goto :goto_1

    .line 384
    :cond_5
    const-string v4, "histogram"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    :goto_1
    if-nez v1, :cond_6

    goto :goto_2

    .line 385
    :cond_6
    const-string v4, "histogramValues"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    :goto_2
    if-eqz v5, :cond_a

    .line 386
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_a

    const/16 v1, 0xa

    .line 387
    new-array v4, v1, [I

    const/4 v6, 0x0

    move v7, v6

    .line 388
    :goto_3
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_8

    .line 389
    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "rating"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    if-lt v8, v3, :cond_7

    if-gt v8, v1, :cond_7

    add-int/lit8 v8, v8, -0x1

    .line 390
    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    aput v9, v4, v8

    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 392
    :cond_8
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :goto_4
    if-ge v6, v1, :cond_9

    .line 393
    aget v3, v4, v6

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 394
    :cond_9
    const-string v1, "bars"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 398
    :cond_a
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p0

    :catchall_0
    move-exception v0

    if-eqz v1, :cond_b

    .line 376
    :try_start_8
    invoke-virtual {v1}, Ljava/util/Scanner;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v1

    :try_start_9
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_5
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p0, :cond_c

    :try_start_a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception p0

    :try_start_b
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_6
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    :catchall_4
    move-exception p0

    if-eqz v4, :cond_d

    .line 372
    :try_start_c
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    goto :goto_7

    :catchall_5
    move-exception v0

    :try_start_d
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d
    :goto_7
    throw p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    :catchall_6
    move-exception p0

    .line 398
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 399
    throw p0
.end method

.method static declared-synchronized imdbFromFile(Ljava/io/File;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/scarlata/blind/Ratings;

    monitor-enter v0

    .line 408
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

    .line 409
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

    .line 410
    const-string v3, "https://datasets.imdbws.com/title.ratings.tsv.gz"

    invoke-static {v3}, Lcom/scarlata/blind/Ratings;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 411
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

    .line 412
    :try_start_3
    new-array v6, v2, [B

    .line 413
    :goto_0
    invoke-virtual {v4, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_0

    const/4 v8, 0x0

    invoke-virtual {v5, v6, v8, v7}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 414
    :cond_0
    invoke-virtual {v1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v6, :cond_2

    .line 415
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

    .line 419
    :cond_1
    :goto_1
    :try_start_6
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    goto :goto_5

    .line 414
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

    .line 411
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

    .line 416
    :try_start_c
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 417
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_1

    :cond_4
    throw v4
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 419
    :goto_4
    :try_start_d
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 420
    throw p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 422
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

    .line 424
    :try_start_f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\t"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 425
    :goto_6
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 426
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    goto :goto_6

    .line 427
    :cond_6
    const-string p1, "\t"

    invoke-virtual {v2, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    .line 428
    aget-object v2, p1, v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    const/4 v4, 0x2

    aget-object p1, p1, v4

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {v2, v3, p1}, Lcom/scarlata/blind/Ratings;->imdbScore(DI)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 431
    :try_start_10
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_1
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .line 428
    monitor-exit v0

    return-object p1

    .line 431
    :cond_7
    :try_start_11
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_1
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    .line 430
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :catchall_5
    move-exception p1

    .line 422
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

    .line 432
    :try_start_14
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 433
    throw p1

    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_7

    throw p0
.end method

.method private static imdbRating(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 353
    :try_start_0
    invoke-static {p1}, Lcom/scarlata/blind/Ratings;->imdbFromApi(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 355
    :catch_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "lbxr-imdb.tsv.gz"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, p1}, Lcom/scarlata/blind/Ratings;->imdbFromFile(Ljava/io/File;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static imdbScore(DI)Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 403
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "value"

    invoke-virtual {v2, v3, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "max"

    const/16 v2, 0xa

    invoke-virtual {p0, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {v1, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p0

    const-string p1, "scores"

    invoke-virtual {v0, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "votes"

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static letterboxdStar(Landroid/view/View;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 674
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 675
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "oneStarRating"

    const-string v3, "id"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 676
    check-cast p0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static open(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 344
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const/16 v0, 0x2710

    .line 345
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x4e20

    .line 346
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 347
    const-string v0, "User-Agent"

    const-string v1, "RatingACiegas/1.3 (Android)"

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

    .line 759
    new-instance v0, Lcom/scarlata/blind/Ratings$11;

    invoke-direct {v0, p1}, Lcom/scarlata/blind/Ratings$11;-><init>(Ljava/util/List;)V

    .line 762
    new-instance v1, Lcom/scarlata/blind/Ratings$12;

    invoke-direct {v1, v0, p1}, Lcom/scarlata/blind/Ratings$12;-><init>(Ljava/lang/Runnable;Ljava/util/List;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static read(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lcom/scarlata/blind/Ratings$Result;)V
    .locals 8

    .line 486
    :try_start_0
    new-instance v7, Landroid/webkit/WebView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v7, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    .line 491
    new-array v2, p0, [Z

    const/4 v0, 0x0

    aput-boolean v0, v2, v0

    .line 492
    new-instance v4, Lcom/scarlata/blind/Ratings$8;

    invoke-direct {v4, v2, v7, p3}, Lcom/scarlata/blind/Ratings$8;-><init>([ZLandroid/webkit/WebView;Lcom/scarlata/blind/Ratings$Result;)V

    .line 500
    sget-object v0, Lcom/scarlata/blind/Ratings;->MAIN:Landroid/os/Handler;

    const-wide/16 v5, 0x61a8

    invoke-virtual {v0, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 501
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    const-string v1, "^www\\."

    const-string v3, ""

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 502
    invoke-virtual {v7}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 503
    invoke-virtual {v7}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/webkit/WebSettings;->setBlockNetworkImage(Z)V

    .line 506
    invoke-virtual {v7}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p0

    invoke-virtual {v7}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/scarlata/blind/Ratings;->desktop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 507
    new-instance p0, Lcom/scarlata/blind/Ratings$9;

    move-object v0, p0

    move-object v3, p2

    move-object v5, v7

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/scarlata/blind/Ratings$9;-><init>(Ljava/lang/String;[ZLjava/lang/String;Ljava/lang/Runnable;Landroid/webkit/WebView;Lcom/scarlata/blind/Ratings$Result;)V

    invoke-virtual {v7, p0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 527
    invoke-virtual {v7, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void

    .line 488
    :catchall_0
    const-string p0, "{}"

    invoke-interface {p3, p0}, Lcom/scarlata/blind/Ratings$Result;->got(Ljava/lang/String;)V

    return-void
.end method

.method private static readFilm(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 3

    .line 440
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

    .line 568
    :try_start_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/scarlata/blind/Ratings;->draw(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 570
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

    .line 317
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 318
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 319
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

    .line 320
    :cond_0
    iget-object v2, p0, Lcom/scarlata/blind/Ratings$Film;->tmdb:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 321
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_1

    const-string v2, " UNION "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 322
    :cond_1
    const-string v2, "{ ?f wdt:P4947 \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/scarlata/blind/Ratings$Film;->tmdb:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 324
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_3

    return-object v0

    .line 325
    :cond_3
    const-string p0, "SELECT DISTINCT * WHERE { { SELECT DISTINCT ?f WHERE { "

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, " } }"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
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

    .line 327
    :cond_4
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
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

    .line 329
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

    .line 330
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

    .line 331
    :goto_2
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_8

    .line 332
    sget-object v6, Lcom/scarlata/blind/Ratings;->SOURCES:[Lcom/scarlata/blind/Ratings$Source;

    array-length v7, v6

    move v8, v2

    :goto_3
    if-ge v8, v7, :cond_7

    aget-object v9, v6, v8

    .line 333
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    iget-object v11, v9, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    if-eqz v10, :cond_6

    .line 334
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

    .line 338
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

    .line 339
    :cond_a
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v0

    :catchall_0
    move-exception v0

    if-eqz v3, :cond_b

    .line 329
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

    .line 339
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 340
    throw v0
.end method

.method private static rounded(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 778
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 779
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 780
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private static row(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 791
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    .line 792
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private static search(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V
    .locals 3

    .line 455
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(function(titles,year){var n=function(s){return s.normalize(\'NFD\').replace(/[\\u0300-\\u036f]/g,\'\').toLowerCase().replace(/[^\\p{L}\\p{N}]+/gu,\' \').trim()};var w=titles.filter(Boolean).map(n),ids={};document.querySelectorAll(\'a[href*=\"/film\"]\').forEach(function(a){var m=a.href.match(/\\/film(\\d+)\\.html/),t=n(a.title||a.textContent);if(!m||!t||w.indexOf(t)<0)return;var c=a.closest(\'.se-it\')||a.closest(\'.movie-card, li, tr\')||a.parentElement;var y=c.textContent.match(/(?:19|20)\\d{2}/g)||[];if(year&&y.some(function(v){return Math.abs(v-year)<=1}))ids[m[1]]=1});var d=location.pathname.match(/\\/film(\\d+)\\.html/);return {found:!!document.querySelector(\'form[action*=\"search.php\"]\'),ids:d?[d[1]]:Object.keys(ids)}})("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iget-object v2, p0, Lcom/scarlata/blind/Ratings$Film;->title:Ljava/lang/String;

    .line 465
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

    .line 466
    invoke-virtual {p1, p0, v1}, Lcom/scarlata/blind/Ratings$Source;->link(Lcom/scarlata/blind/Ratings$Film;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/scarlata/blind/Ratings$7;

    invoke-direct {v2, p0, p1, p2}, Lcom/scarlata/blind/Ratings$7;-><init>(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V

    invoke-static {p2, v1, v0, v2}, Lcom/scarlata/blind/Ratings;->read(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lcom/scarlata/blind/Ratings$Result;)V

    return-void
.end method

.method private static sp(Landroid/content/Context;F)I
    .locals 1

    .line 817
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method private static stars(Landroid/content/Context;Landroid/graphics/drawable/Drawable;II)Landroid/widget/LinearLayout;
    .locals 6

    .line 683
    invoke-static {p0}, Lcom/scarlata/blind/Ratings;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41300000    # 11.0f

    .line 684
    invoke-static {p0, v1}, Lcom/scarlata/blind/Ratings;->sp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p3, :cond_1

    if-eqz p1, :cond_0

    .line 687
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 688
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 689
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 690
    invoke-virtual {v3, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    goto :goto_1

    :cond_0
    const/high16 v3, 0x41100000    # 9.0f

    .line 693
    const-string v4, "graphik_app_regular"

    const-string v5, "\u2605"

    invoke-static {p0, v5, p2, v3, v4}, Lcom/scarlata/blind/Ratings;->text(Landroid/content/Context;Ljava/lang/String;IFLjava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x11

    .line 694
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 697
    :goto_1
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static start(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;)V
    .locals 8

    .line 276
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 278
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

    .line 280
    const-string v3, "scores"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "bars"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p1, Lcom/scarlata/blind/Ratings$Source;->key:Ljava/lang/String;

    const-string v4, "imdb"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    :cond_0
    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 281
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-string v6, "at"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    sub-long/2addr v4, v6

    if-eqz v3, :cond_2

    const-wide/32 v6, 0x240c8400

    goto :goto_1

    :cond_2
    const-wide/32 v6, 0x5265c00

    :goto_1
    cmp-long v3, v4, v6

    if-gez v3, :cond_3

    .line 282
    invoke-static {p0, p1, p2, v2, v1}, Lcom/scarlata/blind/Ratings;->render(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 287
    :catch_0
    :cond_3
    const-string v2, "Buscando la nota\u2026"

    invoke-static {p0, p1, p2, v1, v2}, Lcom/scarlata/blind/Ratings;->render(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 288
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/scarlata/blind/Ratings$5;

    invoke-direct {v2, p0, p1, v0, p2}, Lcom/scarlata/blind/Ratings$5;-><init>(Lcom/scarlata/blind/Ratings$Film;Lcom/scarlata/blind/Ratings$Source;Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 312
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;IFLjava/lang/String;)Landroid/widget/TextView;
    .locals 1

    .line 797
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 798
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 799
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 800
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 801
    invoke-static {p0, p4}, Lcom/scarlata/blind/Ratings;->font(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x0

    .line 802
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private static track(Landroid/content/Context;Lorg/json/JSONObject;)Landroid/widget/LinearLayout;
    .locals 7

    .line 720
    invoke-static {p0}, Lcom/scarlata/blind/Ratings;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    .line 721
    invoke-static {p0, v1}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const v3, -0xd3cbc0

    invoke-static {v3, v2}, Lcom/scarlata/blind/Ratings;->rounded(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 722
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 723
    invoke-static {p0, v1}, Lcom/scarlata/blind/Ratings;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    const v3, -0xaa9989

    invoke-static {v3, v1}, Lcom/scarlata/blind/Ratings;->rounded(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 724
    const-string v1, "value"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    const-string v1, "max"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    div-double/2addr v3, v5

    double-to-float p1, v3

    .line 725
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x1

    invoke-direct {v1, v3, v4, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 726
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

    .line 559
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 560
    :try_start_0
    const-string v1, "id"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 561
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

    .line 162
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

    .line 163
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

    .line 164
    invoke-virtual {v4, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 165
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

    .line 169
    :cond_2
    :goto_2
    const-string v0, "getFilm"

    invoke-static {v3, v0}, Lcom/scarlata/blind/Ratings;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getValue"

    invoke-static {v0, v1}, Lcom/scarlata/blind/Ratings;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 171
    new-instance p0, Lcom/scarlata/blind/Ratings$Film;

    invoke-direct {p0, v0}, Lcom/scarlata/blind/Ratings$Film;-><init>(Ljava/lang/Object;)V

    invoke-static {p1, p0}, Lcom/scarlata/blind/Ratings;->fill(Landroid/widget/LinearLayout;Lcom/scarlata/blind/Ratings$Film;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :cond_3
    const/16 v0, 0x14

    if-ge p2, v0, :cond_4

    .line 178
    sget-object v0, Lcom/scarlata/blind/Ratings;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/scarlata/blind/Ratings$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/scarlata/blind/Ratings$1;-><init>(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V

    const-wide/16 p0, 0x1f4

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :catchall_0
    :cond_4
    return-void
.end method
