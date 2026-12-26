.class public final Lcom/scarlata/blind/FilmAffinity;
.super Ljava/lang/Object;
.source "FilmAffinity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/scarlata/blind/FilmAffinity$Film;,
        Lcom/scarlata/blind/FilmAffinity$Result;
    }
.end annotation


# static fields
.field private static final DAY:J = 0x5265c00L

.field private static final FA:Ljava/lang/String; = "https://www.filmaffinity.com/es/"

.field private static final MAIN:Landroid/os/Handler;

.field static final READ_FILM:Ljava/lang/String; = "(function(){var a=document.querySelector(\'#movie-rat-avg\');var c=document.querySelector(\'#rat-avg-container [itemprop=ratingCount]\');var m=document.documentElement.innerHTML.match(/RatingBars\\([^\\[\\]]*\\[([\\d.,\\s]+)\\]/);return {found:!!document.querySelector(\'#main-title\'),avg:a?a.getAttribute(\'content\'):null,votes:c?c.getAttribute(\'content\'):null,bars:m?m[1].split(\',\').map(Number).reverse():null}})()"

.field private static final TAG:Ljava/lang/String; = "lbxr-fa"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 50
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/scarlata/blind/FilmAffinity;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V
    .locals 0

    .line 46
    invoke-static {p0, p1, p2}, Lcom/scarlata/blind/FilmAffinity;->waitForFilm(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    invoke-static {p0, p1}, Lcom/scarlata/blind/FilmAffinity;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 46
    invoke-static {p0, p1, p2, p3}, Lcom/scarlata/blind/FilmAffinity;->loadFilm(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 46
    invoke-static {p0, p1, p2}, Lcom/scarlata/blind/FilmAffinity;->search(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;)V

    return-void
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .locals 1

    .line 46
    sget-object v0, Lcom/scarlata/blind/FilmAffinity;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$500(Landroid/content/SharedPreferences;Lcom/scarlata/blind/FilmAffinity$Film;Lorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    invoke-static {p0, p1, p2}, Lcom/scarlata/blind/FilmAffinity;->save(Landroid/content/SharedPreferences;Lcom/scarlata/blind/FilmAffinity$Film;Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$600(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    .line 46
    invoke-static {p0, p1, p2, p3}, Lcom/scarlata/blind/FilmAffinity;->render(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 46
    invoke-static {p0}, Lcom/scarlata/blind/FilmAffinity;->idOnly(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static attach(Ljava/lang/Object;Landroid/widget/LinearLayout;)V
    .locals 6

    .line 66
    const-string v0, "lbxr-fa"

    :try_start_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    return-void

    .line 67
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 68
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 69
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 70
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v0, v2}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 71
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 72
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v3, v4}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v4, v5}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v0, v3, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 73
    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x0

    .line 74
    invoke-static {p0, v1, p1}, Lcom/scarlata/blind/FilmAffinity;->waitForFilm(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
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

    .line 438
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 v1, 0x1

    .line 439
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 440
    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 433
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

.method private static idOnly(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 288
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "id"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static loadFilm(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 2

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://www.filmaffinity.com/es/film"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".html"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/scarlata/blind/FilmAffinity$3;

    invoke-direct {v1, p3, p2, p0, p1}, Lcom/scarlata/blind/FilmAffinity$3;-><init>(Ljava/lang/String;Landroid/content/SharedPreferences;Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;)V

    const-string p0, "(function(){var a=document.querySelector(\'#movie-rat-avg\');var c=document.querySelector(\'#rat-avg-container [itemprop=ratingCount]\');var m=document.documentElement.innerHTML.match(/RatingBars\\([^\\[\\]]*\\[([\\d.,\\s]+)\\]/);return {found:!!document.querySelector(\'#main-title\'),avg:a?a.getAttribute(\'content\'):null,votes:c?c.getAttribute(\'content\'):null,bars:m?m[1].split(\',\').map(Number).reverse():null}})()"

    invoke-static {p1, v0, p0, v1}, Lcom/scarlata/blind/FilmAffinity;->read(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lcom/scarlata/blind/FilmAffinity$Result;)V

    return-void
.end method

.method private static pressForStars(Landroid/view/View;Landroid/widget/TextView;D)V
    .locals 7

    .line 384
    new-instance v0, Ljava/util/Locale;

    const-string v1, "es"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/text/NumberFormat;->getNumberInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v0

    const/4 v1, 0x1

    .line 385
    invoke-virtual {v0, v1}, Ljava/text/NumberFormat;->setMinimumFractionDigits(I)V

    const/4 v1, 0x2

    .line 386
    invoke-virtual {v0, v1}, Ljava/text/NumberFormat;->setMaximumFractionDigits(I)V

    .line 387
    invoke-virtual {v0, p2, p3}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v2

    .line 388
    new-instance v3, Landroid/text/SpannableString;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    div-double/2addr p2, v5

    invoke-virtual {v0, p2, p3}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "/5"

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v3, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 389
    new-instance p2, Landroid/text/style/RelativeSizeSpan;

    const p3, 0x3f19999a    # 0.6f

    invoke-direct {p2, p3}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result p3

    sub-int/2addr p3, v1

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {v3, p2, p3, v0, v1}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 391
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 392
    invoke-virtual {p1, v1, v1}, Landroid/widget/TextView;->measure(II)V

    .line 393
    invoke-virtual {p1}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 394
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 395
    new-instance p2, Lcom/scarlata/blind/FilmAffinity$8;

    invoke-direct {p2, p1, v2}, Lcom/scarlata/blind/FilmAffinity$8;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 401
    new-instance p3, Lcom/scarlata/blind/FilmAffinity$9;

    invoke-direct {p3, p2, p1, v3}, Lcom/scarlata/blind/FilmAffinity$9;-><init>(Ljava/lang/Runnable;Landroid/widget/TextView;Landroid/text/SpannableString;)V

    invoke-virtual {p0, p3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private static read(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lcom/scarlata/blind/FilmAffinity$Result;)V
    .locals 7

    .line 240
    :try_start_0
    new-instance v6, Landroid/webkit/WebView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v6, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    .line 245
    new-array v1, p0, [Z

    const/4 v0, 0x0

    aput-boolean v0, v1, v0

    .line 246
    new-instance v3, Lcom/scarlata/blind/FilmAffinity$5;

    invoke-direct {v3, v1, v6, p3}, Lcom/scarlata/blind/FilmAffinity$5;-><init>([ZLandroid/webkit/WebView;Lcom/scarlata/blind/FilmAffinity$Result;)V

    .line 254
    sget-object v0, Lcom/scarlata/blind/FilmAffinity;->MAIN:Landroid/os/Handler;

    const-wide/16 v4, 0x61a8

    invoke-virtual {v0, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 255
    invoke-virtual {v6}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 256
    invoke-virtual {v6}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/webkit/WebSettings;->setBlockNetworkImage(Z)V

    .line 257
    new-instance p0, Lcom/scarlata/blind/FilmAffinity$6;

    move-object v0, p0

    move-object v2, p2

    move-object v4, v6

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/scarlata/blind/FilmAffinity$6;-><init>([ZLjava/lang/String;Ljava/lang/Runnable;Landroid/webkit/WebView;Lcom/scarlata/blind/FilmAffinity$Result;)V

    invoke-virtual {v6, p0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 277
    invoke-virtual {v6, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void

    .line 242
    :catchall_0
    const-string p0, "{}"

    invoke-interface {p3, p1, p0}, Lcom/scarlata/blind/FilmAffinity$Result;->got(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static render(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 22

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .line 298
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 299
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    if-eqz v1, :cond_0

    .line 300
    const-string v3, "id"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "https://www.filmaffinity.com/es/film"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".html"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/scarlata/blind/FilmAffinity;->searchUrl(Lcom/scarlata/blind/FilmAffinity$Film;)Ljava/lang/String;

    move-result-object v3

    .line 301
    :goto_0
    new-instance v4, Lcom/scarlata/blind/FilmAffinity$7;

    invoke-direct {v4, v2, v3}, Lcom/scarlata/blind/FilmAffinity$7;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 310
    invoke-static {v2}, Lcom/scarlata/blind/FilmAffinity;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    const/16 v5, 0x10

    .line 311
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 312
    const-string v5, "FilmAffinity"

    const/4 v6, -0x1

    const/high16 v7, 0x41300000    # 11.0f

    invoke-static {v2, v5, v6, v7}, Lcom/scarlata/blind/FilmAffinity;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v5

    .line 313
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 314
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v9, -0xb97d4c

    .line 315
    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v9, 0x40400000    # 3.0f

    .line 316
    invoke-static {v2, v9}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 317
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v8, 0x40c00000    # 6.0f

    .line 318
    invoke-static {v2, v8}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x40000000    # 2.0f

    invoke-static {v2, v10}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v2, v8}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v2, v10}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v5, v9, v11, v8, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 319
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 320
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x0

    const/4 v11, 0x1

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v8, v9, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    const-string v5, "avg"

    if-nez p3, :cond_1

    if-eqz v1, :cond_1

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    move v8, v11

    goto :goto_1

    :cond_1
    move v8, v9

    :goto_1
    if-eqz v8, :cond_2

    .line 322
    const-string v13, "votes"

    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    if-lez v14, :cond_2

    .line 323
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v15, Ljava/util/Locale;

    const-string v12, "es"

    invoke-direct {v15, v12}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-static {v15}, Ljava/text/NumberFormat;->getIntegerInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v12

    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    int-to-long v9, v13

    invoke-virtual {v12, v9, v10}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " votos"

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const v10, -0x998878

    invoke-static {v2, v9, v10, v7}, Lcom/scarlata/blind/FilmAffinity;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 325
    :cond_2
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 326
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v10, -0xbbaa9a

    .line 327
    invoke-virtual {v9, v10}, Landroid/view/View;->setBackgroundColor(I)V

    .line 328
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f000000    # 0.5f

    invoke-static {v2, v13}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v11, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    invoke-direct {v12, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x40a00000    # 5.0f

    .line 329
    invoke-static {v2, v6}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v13

    const/high16 v14, 0x41200000    # 10.0f

    invoke-static {v2, v14}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v14

    const/4 v15, 0x0

    invoke-virtual {v12, v15, v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 330
    invoke-virtual {v0, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 333
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v8, :cond_3

    const/4 v4, 0x0

    .line 334
    :cond_3
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    xor-int/lit8 v3, v8, 0x1

    .line 335
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const v3, -0x665545

    if-nez v8, :cond_5

    if-eqz p3, :cond_4

    move-object/from16 v1, p3

    goto :goto_2

    .line 337
    :cond_4
    const-string v1, "Sin nota en FilmAffinity."

    :goto_2
    const/high16 v4, 0x41500000    # 13.0f

    invoke-static {v2, v1, v3, v4}, Lcom/scarlata/blind/FilmAffinity;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 341
    :cond_5
    invoke-static {v2}, Lcom/scarlata/blind/FilmAffinity;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    const/16 v8, 0x50

    .line 342
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 343
    const-string v9, "bars"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    const v12, -0xa05720

    if-eqz v9, :cond_8

    .line 345
    const-string v13, "\u2605"

    invoke-static {v2, v13, v12, v7}, Lcom/scarlata/blind/FilmAffinity;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v13

    invoke-virtual {v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 346
    invoke-static {v2}, Lcom/scarlata/blind/FilmAffinity;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v13

    .line 347
    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v8, 0x42600000    # 56.0f

    .line 348
    invoke-static {v2, v8}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v8

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    const/4 v7, 0x0

    .line 350
    :goto_3
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v12

    move-object/from16 v18, v4

    const-wide/16 v3, 0x0

    if-ge v7, v12, :cond_6

    invoke-virtual {v9, v7, v3, v4}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v3

    invoke-static {v14, v15, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v14

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v4, v18

    const v3, -0x665545

    goto :goto_3

    :cond_6
    const/4 v7, 0x0

    .line 351
    :goto_4
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v7, v12, :cond_7

    .line 352
    new-instance v12, Landroid/view/View;

    invoke-direct {v12, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 353
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 354
    invoke-virtual {v6, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v10, 0x40000000    # 2.0f

    .line 355
    invoke-static {v2, v10}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const/16 v4, 0x8

    .line 356
    new-array v4, v4, [F

    const/16 v16, 0x0

    aput v3, v4, v16

    aput v3, v4, v11

    const/16 v17, 0x2

    aput v3, v4, v17

    const/16 v17, 0x3

    aput v3, v4, v17

    const/4 v3, 0x4

    const/16 v17, 0x0

    aput v17, v4, v3

    const/4 v3, 0x5

    aput v17, v4, v3

    const/4 v3, 0x6

    aput v17, v4, v3

    const/4 v3, 0x7

    aput v17, v4, v3

    invoke-virtual {v6, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 357
    invoke-virtual {v12, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 358
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    .line 359
    invoke-static {v2, v4}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-double v10, v8

    move-object/from16 v21, v5

    const-wide/16 v4, 0x0

    invoke-virtual {v9, v7, v4, v5}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v19

    mul-double v10, v10, v19

    div-double/2addr v10, v14

    double-to-int v10, v10

    invoke-static {v6, v10}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    invoke-direct {v3, v11, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 360
    invoke-static {v2, v10}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 361
    invoke-virtual {v13, v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    move-wide v3, v4

    move-object/from16 v5, v21

    const/high16 v6, 0x40a00000    # 5.0f

    const v10, -0xbbaa9a

    const/4 v11, 0x1

    goto :goto_4

    :cond_7
    move-object/from16 v21, v5

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    .line 363
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x40a00000    # 5.0f

    .line 364
    invoke-static {v2, v4}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v2, v4}, Lcom/scarlata/blind/FilmAffinity;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v3, v5, v11, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    move-object/from16 v4, v18

    .line 365
    invoke-virtual {v4, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_5

    :cond_8
    move-object/from16 v21, v5

    .line 367
    :goto_5
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 368
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 369
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 370
    const-string v6, ""

    const/high16 v7, 0x41e00000    # 28.0f

    const v8, -0x665545

    invoke-static {v2, v6, v8, v7}, Lcom/scarlata/blind/FilmAffinity;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v6

    .line 371
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 372
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 373
    const-string v5, "sans-serif-light"

    const/4 v7, 0x0

    invoke-static {v5, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 374
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 375
    const-string v5, "\u2605\u2605\u2605\u2605\u2605"

    const v7, -0xa05720

    const/high16 v8, 0x41300000    # 11.0f

    invoke-static {v2, v5, v7, v8}, Lcom/scarlata/blind/FilmAffinity;->text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 376
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 377
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, v21

    .line 378
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {v4, v6, v0, v1}, Lcom/scarlata/blind/FilmAffinity;->pressForStars(Landroid/view/View;Landroid/widget/TextView;D)V

    return-void
.end method

.method static resolve(Lcom/scarlata/blind/FilmAffinity$Film;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 158
    iget-object v1, p0, Lcom/scarlata/blind/FilmAffinity$Film;->imdb:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, "\" }"

    if-nez v1, :cond_0

    const-string v1, "{ ?f wdt:P345 \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/scarlata/blind/FilmAffinity$Film;->imdb:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    :cond_0
    iget-object v1, p0, Lcom/scarlata/blind/FilmAffinity$Film;->tmdb:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 160
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_1

    const-string v1, " UNION "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    :cond_1
    const-string v1, "{ ?f wdt:P4947 \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/scarlata/blind/FilmAffinity$Film;->tmdb:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_3

    return-object v1

    .line 164
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "SELECT DISTINCT ?id WHERE { "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " ?f wdt:P480 ?id }"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 165
    new-instance v0, Ljava/net/URL;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://query.wikidata.org/sparql?format=json&query="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 166
    const-string v3, "UTF-8"

    invoke-static {p0, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const/16 v0, 0x2710

    .line 167
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x3a98

    .line 168
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 169
    const-string v0, "Accept"

    const-string v2, "application/sparql-results+json"

    invoke-virtual {p0, v0, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    const-string v0, "User-Agent"

    const-string v2, "RatingACiegas/1.2 (Android)"

    invoke-virtual {p0, v0, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    :try_start_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    new-instance v2, Ljava/util/Scanner;

    invoke-direct {v2, v0, v3}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const-string v3, "\\A"

    invoke-virtual {v2, v3}, Ljava/util/Scanner;->useDelimiter(Ljava/lang/String;)Ljava/util/Scanner;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 172
    :try_start_2
    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {v2}, Ljava/util/Scanner;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {v2}, Ljava/util/Scanner;->next()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_4
    const-string v4, "{}"

    :goto_0
    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "results"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "bindings"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 173
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v4, :cond_7

    if-eqz v2, :cond_5

    .line 176
    :try_start_3
    invoke-virtual {v2}, Ljava/util/Scanner;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_5
    if-eqz v0, :cond_6

    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 177
    :cond_6
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v1

    :cond_7
    const/4 v4, 0x0

    .line 174
    :try_start_5
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "value"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 175
    const-string v4, "\\d+"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v4, :cond_8

    move-object v1, v3

    :cond_8
    if-eqz v2, :cond_9

    .line 176
    :try_start_6
    invoke-virtual {v2}, Ljava/util/Scanner;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :cond_9
    if-eqz v0, :cond_a

    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 177
    :cond_a
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v1

    :catchall_0
    move-exception v1

    if-eqz v2, :cond_b

    .line 171
    :try_start_8
    invoke-virtual {v2}, Ljava/util/Scanner;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_9
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_1
    throw v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception v1

    if-eqz v0, :cond_c

    :try_start_a
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    :try_start_b
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_2
    throw v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :catchall_4
    move-exception v0

    .line 177
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 178
    throw v0
.end method

.method private static row(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 418
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    .line 419
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private static save(Landroid/content/SharedPreferences;Lcom/scarlata/blind/FilmAffinity$Film;Lorg/json/JSONObject;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 281
    const-string v0, "at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p2, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 282
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 283
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    const/16 v1, 0x12c

    if-le p0, v1, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 284
    :cond_0
    iget-object p0, p1, Lcom/scarlata/blind/FilmAffinity$Film;->key:Ljava/lang/String;

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static search(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;)V
    .locals 3

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(function(titles,year){var n=function(s){return s.normalize(\'NFD\').replace(/[\\u0300-\\u036f]/g,\'\').toLowerCase().replace(/[^\\p{L}\\p{N}]+/gu,\' \').trim()};var w=titles.filter(Boolean).map(n),ids={};document.querySelectorAll(\'a[href*=\"/film\"]\').forEach(function(a){var m=a.href.match(/\\/film(\\d+)\\.html/),t=n(a.title||a.textContent);if(!m||!t||w.indexOf(t)<0)return;var c=a.closest(\'.se-it\')||a.closest(\'.movie-card, li, tr\')||a.parentElement;var y=c.textContent.match(/(?:19|20)\\d{2}/g)||[];if(year&&y.some(function(v){return Math.abs(v-year)<=1}))ids[m[1]]=1});var d=location.pathname.match(/\\/film(\\d+)\\.html/);return {found:!!document.querySelector(\'form[action*=\"search.php\"]\'),ids:d?[d[1]]:Object.keys(ids)}})("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iget-object v2, p0, Lcom/scarlata/blind/FilmAffinity$Film;->title:Ljava/lang/String;

    .line 214
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v1

    iget-object v2, p0, Lcom/scarlata/blind/FilmAffinity$Film;->original:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/scarlata/blind/FilmAffinity$Film;->year:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 215
    invoke-static {p0}, Lcom/scarlata/blind/FilmAffinity;->searchUrl(Lcom/scarlata/blind/FilmAffinity$Film;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/scarlata/blind/FilmAffinity$4;

    invoke-direct {v2, p0, p1, p2}, Lcom/scarlata/blind/FilmAffinity$4;-><init>(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;)V

    invoke-static {p1, v1, v0, v2}, Lcom/scarlata/blind/FilmAffinity;->read(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Lcom/scarlata/blind/FilmAffinity$Result;)V

    return-void
.end method

.method private static searchUrl(Lcom/scarlata/blind/FilmAffinity$Film;)Ljava/lang/String;
    .locals 2

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://www.filmaffinity.com/es/search.php?stype=title&stext="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/scarlata/blind/FilmAffinity$Film;->title:Ljava/lang/String;

    invoke-static {p0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static start(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;)V
    .locals 7

    .line 130
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "lbxr_fa"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 132
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/scarlata/blind/FilmAffinity$Film;->key:Ljava/lang/String;

    const-string v4, "{}"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 133
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-string v5, "at"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-string v5, "avg"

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

    .line 134
    invoke-static {p0, p1, v2, v1}, Lcom/scarlata/blind/FilmAffinity;->render(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 139
    :catch_0
    :cond_1
    const-string v2, "Buscando la nota\u2026"

    invoke-static {p0, p1, v1, v2}, Lcom/scarlata/blind/FilmAffinity;->render(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 140
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/scarlata/blind/FilmAffinity$2;

    invoke-direct {v2, p0, p1, v0}, Lcom/scarlata/blind/FilmAffinity$2;-><init>(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;Landroid/content/SharedPreferences;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 152
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;
    .locals 1

    .line 424
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 425
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 426
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 427
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p0, 0x0

    .line 428
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private static waitForFilm(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V
    .locals 7

    .line 83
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

    .line 84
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

    .line 85
    invoke-virtual {v4, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 86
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

    .line 90
    :cond_2
    :goto_2
    const-string v0, "getFilm"

    invoke-static {v3, v0}, Lcom/scarlata/blind/FilmAffinity;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getValue"

    invoke-static {v0, v1}, Lcom/scarlata/blind/FilmAffinity;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 92
    new-instance p0, Lcom/scarlata/blind/FilmAffinity$Film;

    invoke-direct {p0, v0}, Lcom/scarlata/blind/FilmAffinity$Film;-><init>(Ljava/lang/Object;)V

    invoke-static {p0, p1}, Lcom/scarlata/blind/FilmAffinity;->start(Lcom/scarlata/blind/FilmAffinity$Film;Landroid/widget/LinearLayout;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :cond_3
    const/16 v0, 0x14

    if-ge p2, v0, :cond_4

    .line 99
    sget-object v0, Lcom/scarlata/blind/FilmAffinity;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/scarlata/blind/FilmAffinity$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/scarlata/blind/FilmAffinity$1;-><init>(Ljava/lang/Object;Landroid/widget/LinearLayout;I)V

    const-wide/16 p0, 0x1f4

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :catchall_0
    :cond_4
    return-void
.end method
