.class final Lcom/scarlata/blind/Ratings$ScoreText;
.super Ljava/lang/Object;
.source "Ratings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/scarlata/blind/Ratings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ScoreText"
.end annotation


# instance fields
.field private final of5:Landroid/text/SpannableString;

.field private final own:Ljava/lang/String;

.field final view:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Lorg/json/JSONObject;F)V
    .locals 10

    .line 623
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 624
    const-string v0, "value"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v0

    const-string v2, "max"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    .line 625
    invoke-static {}, Lcom/scarlata/blind/Ratings;->access$1000()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v4}, Ljava/text/NumberFormat;->getNumberInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v4

    const/4 v5, 0x2

    .line 626
    invoke-virtual {v4, v5}, Ljava/text/NumberFormat;->setMaximumFractionDigits(I)V

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    cmpl-double v6, v2, v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez v6, :cond_0

    move v6, v7

    goto :goto_0

    :cond_0
    move v6, v8

    .line 627
    :goto_0
    invoke-virtual {v4, v6}, Ljava/text/NumberFormat;->setMinimumFractionDigits(I)V

    .line 628
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0, v1}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "percent"

    invoke-virtual {p2, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p2

    const-string v9, ""

    if-eqz p2, :cond_1

    const-string p2, "%"

    goto :goto_1

    :cond_1
    move-object p2, v9

    :goto_1
    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/scarlata/blind/Ratings$ScoreText;->own:Ljava/lang/String;

    .line 629
    invoke-virtual {v4, v7}, Ljava/text/NumberFormat;->setMinimumFractionDigits(I)V

    .line 630
    new-instance p2, Landroid/text/SpannableString;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4014000000000000L    # 5.0

    mul-double/2addr v0, v2

    invoke-virtual {v4, v0, v1}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/5"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    iput-object p2, p0, Lcom/scarlata/blind/Ratings$ScoreText;->of5:Landroid/text/SpannableString;

    .line 631
    new-instance v0, Landroid/text/style/RelativeSizeSpan;

    const v1, 0x3f19999a    # 0.6f

    invoke-direct {v0, v1}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {p2}, Landroid/text/SpannableString;->length()I

    move-result v1

    sub-int/2addr v1, v5

    invoke-virtual {p2}, Landroid/text/SpannableString;->length()I

    move-result v2

    invoke-virtual {p2, v0, v1, v2, v8}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    const v0, -0x665545

    .line 632
    invoke-static {p1, v9, v0, p3}, Lcom/scarlata/blind/Ratings;->access$1100(Landroid/content/Context;Ljava/lang/String;IF)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    .line 633
    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 634
    const-string p3, "sans-serif-light"

    invoke-static {p3, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 636
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p3, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 637
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 638
    invoke-virtual {p1, v8, v8}, Landroid/widget/TextView;->measure(II)V

    .line 639
    invoke-virtual {p1}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 640
    invoke-virtual {p0, v8}, Lcom/scarlata/blind/Ratings$ScoreText;->show(Z)V

    return-void
.end method


# virtual methods
.method show(Z)V
    .locals 2

    .line 644
    iget-object v0, p0, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    iget-object v1, p0, Lcom/scarlata/blind/Ratings$ScoreText;->of5:Landroid/text/SpannableString;

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/scarlata/blind/Ratings$ScoreText;->own:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 645
    iget-object p0, p0, Lcom/scarlata/blind/Ratings$ScoreText;->view:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    const p1, -0x221101

    goto :goto_1

    :cond_1
    const p1, -0x665545

    :goto_1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method
