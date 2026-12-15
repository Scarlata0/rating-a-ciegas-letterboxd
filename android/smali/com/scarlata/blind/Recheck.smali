.class public final Lcom/scarlata/blind/Recheck;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final f:Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;
.field private final b:Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;

.method public constructor <init>(Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/scarlata/blind/Recheck;->f:Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;
    iput-object p2, p0, Lcom/scarlata/blind/Recheck;->b:Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;
    return-void
.end method

.method public run()V
    .locals 6
    iget-object v0, p0, Lcom/scarlata/blind/Recheck;->f:Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;
    iget-object v1, p0, Lcom/scarlata/blind/Recheck;->b:Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;
    invoke-virtual {v1}, Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v3
    const-string v4, "lbxr-h"
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :stop

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->isAdded()Z
    move-result v3
    if-eqz v3, :stop_clear
    invoke-virtual {v0}, Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;->getBinding$app()Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;
    move-result-object v3
    if-ne v3, v1, :stop_clear

    invoke-static {v0}, Lcom/scarlata/blind/Blind;->isWatched(Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;)Z
    move-result v3
    if-eqz v3, :again
    const-string v4, "lbxr-r"
    invoke-virtual {v2, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    invoke-virtual {v0, v1}, Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;->updateFragment$app(Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)V
    return-void

    :again
    const-wide/16 v4, 0x5dc
    invoke-virtual {v2, p0, v4, v5}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void

    :stop_clear
    const/4 v4, 0x0
    invoke-virtual {v2, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    :stop
    return-void
.end method
