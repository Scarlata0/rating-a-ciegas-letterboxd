.class public final Lcom/scarlata/blind/Blind;
.super Ljava/lang/Object;

.method public static apply(Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)V
    .locals 4

    if-eqz p1, :ret
    instance-of v0, p0, Lcom/letterboxd/letterboxd/ui/fragments/film/FilmRatingsHistogramFragment;
    if-eqz v0, :ret

    invoke-virtual {p1}, Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v1
    const-string v2, "lbxr-r"
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :reveal

    invoke-static {p0}, Lcom/scarlata/blind/Blind;->isWatched(Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;)Z
    move-result v3
    if-eqz v3, :hide
    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :reveal
    invoke-static {p1}, Lcom/scarlata/blind/Blind;->show(Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)V
    invoke-static {p0, v0}, Lcom/scarlata/blind/FilmAffinity;->attach(Ljava/lang/Object;Landroid/widget/LinearLayout;)V
    return-void

    :hide
    invoke-static {p0, p1}, Lcom/scarlata/blind/Blind;->hide(Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)V

    :ret
    return-void
.end method

.method public static isWatched(Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;)Z
    .locals 2

    :try_start
    check-cast p0, Lcom/letterboxd/letterboxd/ui/fragments/film/FilmRatingsHistogramFragment;
    invoke-static {p0}, Lcom/letterboxd/letterboxd/ui/fragments/film/FilmRatingsHistogramFragment;->access$getModel(Lcom/letterboxd/letterboxd/ui/fragments/film/FilmRatingsHistogramFragment;)Lcom/letterboxd/letterboxd/ui/fragments/film/FilmViewModel;
    move-result-object v0
    invoke-virtual {v0}, Lcom/letterboxd/letterboxd/ui/fragments/film/FilmViewModel;->getMemberRelationship()Lkotlinx/coroutines/flow/StateFlow;
    move-result-object v0
    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;
    move-result-object v0
    instance-of v1, v0, Lcom/letterboxd/api/model/FilmRelationship;
    if-eqz v1, :no
    check-cast v0, Lcom/letterboxd/api/model/FilmRelationship;
    invoke-virtual {v0}, Lcom/letterboxd/api/model/FilmRelationship;->getWatched()Z
    move-result v1
    :try_end
    .catchall {:try_start .. :try_end} :no

    return v1

    :no
    const/4 v1, 0x0
    return v1
.end method

.method public static hide(Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)V
    .locals 7

    iget-object v0, p1, Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;->sectionTitle:Landroid/widget/TextView;
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1}, Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v2
    const-string v3, "lbxr-gate"
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v4
    if-nez v4, :have
    invoke-static {p0, p1}, Lcom/scarlata/blind/Blind;->buildGate(Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)Landroid/widget/LinearLayout;
    move-result-object v4
    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    :have
    const/4 v1, 0x0
    invoke-virtual {v4, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v3
    const-string v1, "lbxr-h"
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :done
    invoke-virtual {v2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    new-instance v3, Lcom/scarlata/blind/Recheck;
    invoke-direct {v3, p0, p1}, Lcom/scarlata/blind/Recheck;-><init>(Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)V
    const-wide/16 v5, 0x5dc
    invoke-virtual {v2, v3, v5, v6}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :done
    return-void
.end method

.method public static show(Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)V
    .locals 3

    iget-object v0, p0, Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;->sectionTitle:Landroid/widget/TextView;
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    const-string v1, "lbxr-gate"
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :end
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :end
    return-void
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float v0, v0, p1
    const/high16 v1, 0x3f000000
    add-float v0, v0, v1
    float-to-int v0, v0
    return v0
.end method

.method public static tv(Landroid/content/Context;Ljava/lang/String;IFZ)Landroid/widget/TextView;
    .locals 2
    new-instance v0, Landroid/widget/TextView;
    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v1, 0x2
    invoke-virtual {v0, v1, p3}, Landroid/widget/TextView;->setTextSize(IF)V
    const/16 v1, 0x11
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V
    if-eqz p4, :nb
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :nb
    return-object v0
.end method

.method public static btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 4
    const/high16 v1, 0x41400000
    const/4 v2, 0x1
    invoke-static {p0, p1, p3, v1, v2}, Lcom/scarlata/blind/Blind;->tv(Landroid/content/Context;Ljava/lang/String;IFZ)Landroid/widget/TextView;
    move-result-object v0
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    invoke-virtual {v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v2, 0x40400000
    invoke-static {p0, v2}, Lcom/scarlata/blind/Blind;->dp(Landroid/content/Context;F)I
    move-result v2
    int-to-float v2, v2
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/high16 v2, 0x41400000
    invoke-static {p0, v2}, Lcom/scarlata/blind/Blind;->dp(Landroid/content/Context;F)I
    move-result v2
    const/high16 v3, 0x40e00000
    invoke-static {p0, v3}, Lcom/scarlata/blind/Blind;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/view/View;->setPadding(IIII)V
    return-object v0
.end method

.method public static buildGate(Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)Landroid/widget/LinearLayout;
    .locals 12

    invoke-virtual {p1}, Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0x11
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V
    const-string v2, "lbxr-gate"
    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/high16 v2, 0x41600000
    invoke-static {v0, v2}, Lcom/scarlata/blind/Blind;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v2, 0x41800000
    invoke-static {v0, v2}, Lcom/scarlata/blind/Blind;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual {v1, v3, v4, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const v2, 0xff1c2228
    invoke-virtual {v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/high16 v2, 0x40800000
    invoke-static {v0, v2}, Lcom/scarlata/blind/Blind;->dp(Landroid/content/Context;F)I
    move-result v6
    int-to-float v6, v6
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    const/high16 v2, 0x3f800000
    invoke-static {v0, v2}, Lcom/scarlata/blind/Blind;->dp(Landroid/content/Context;F)I
    move-result v7
    const v8, 0xff445566
    const/high16 v2, 0x40800000
    invoke-static {v0, v2}, Lcom/scarlata/blind/Blind;->dp(Landroid/content/Context;F)I
    move-result v9
    int-to-float v9, v9
    const/high16 v2, 0x40400000
    invoke-static {v0, v2}, Lcom/scarlata/blind/Blind;->dp(Landroid/content/Context;F)I
    move-result v10
    int-to-float v10, v10
    invoke-virtual {v5, v7, v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V
    invoke-virtual {v1, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -0x1
    const/4 v7, -0x2
    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v2, 0x41400000
    invoke-static {v0, v2}, Lcom/scarlata/blind/Blind;->dp(Landroid/content/Context;F)I
    move-result v6
    const/high16 v2, 0x40800000
    invoke-static {v0, v2}, Lcom/scarlata/blind/Blind;->dp(Landroid/content/Context;F)I
    move-result v7
    invoke-virtual {v5, v4, v6, v4, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v1, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "Puntuación oculta"
    const v5, 0xffddeeff
    const/high16 v6, 0x41600000
    const/4 v7, 0x1
    invoke-static {v0, v2, v5, v6, v7}, Lcom/scarlata/blind/Blind;->tv(Landroid/content/Context;Ljava/lang/String;IFZ)Landroid/widget/TextView;
    move-result-object v3
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v2, "Registra la película para verla, o desvélala ahora si no te importa saber lo que opina la gente."
    const v5, 0xff99aabb
    const/high16 v6, 0x41500000
    const/4 v7, 0x0
    invoke-static {v0, v2, v5, v6, v7}, Lcom/scarlata/blind/Blind;->tv(Landroid/content/Context;Ljava/lang/String;IFZ)Landroid/widget/TextView;
    move-result-object v4
    const/high16 v2, 0x40c00000
    invoke-static {v0, v2}, Lcom/scarlata/blind/Blind;->dp(Landroid/content/Context;F)I
    move-result v5
    const/high16 v2, 0x41400000
    invoke-static {v0, v2}, Lcom/scarlata/blind/Blind;->dp(Landroid/content/Context;F)I
    move-result v6
    const/4 v7, 0x0
    invoke-virtual {v4, v7, v5, v7, v6}, Landroid/view/View;->setPadding(IIII)V
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout;
    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0x11
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v2, "Mostrar puntuación"
    const v6, 0xff00ac1c
    const/4 v7, -0x1
    invoke-static {v0, v2, v6, v7}, Lcom/scarlata/blind/Blind;->btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    move-result-object v8
    invoke-virtual {v5, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v2, "Mejor no"
    const v6, 0xff445566
    const v7, 0xffddeeff
    invoke-static {v0, v2, v6, v7}, Lcom/scarlata/blind/Blind;->btn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    move-result-object v9
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -0x2
    invoke-direct {v10, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v2, 0x41000000
    invoke-static {v0, v2}, Lcom/scarlata/blind/Blind;->dp(Landroid/content/Context;F)I
    move-result v6
    const/4 v7, 0x0
    invoke-virtual {v10, v6, v7, v7, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V
    invoke-virtual {v9, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    const/16 v2, 0x8
    invoke-virtual {v9, v2}, Landroid/view/View;->setVisibility(I)V
    invoke-virtual {v5, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v10, Lcom/scarlata/blind/Click;
    invoke-direct {v10}, Lcom/scarlata/blind/Click;-><init>()V
    iput-object p0, v10, Lcom/scarlata/blind/Click;->f:Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;
    iput-object p1, v10, Lcom/scarlata/blind/Click;->b:Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;
    iput-object v3, v10, Lcom/scarlata/blind/Click;->title:Landroid/widget/TextView;
    iput-object v4, v10, Lcom/scarlata/blind/Click;->text:Landroid/widget/TextView;
    iput-object v8, v10, Lcom/scarlata/blind/Click;->b1:Landroid/widget/TextView;
    iput-object v9, v10, Lcom/scarlata/blind/Click;->b2:Landroid/widget/TextView;
    invoke-virtual {v8, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v9, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method
