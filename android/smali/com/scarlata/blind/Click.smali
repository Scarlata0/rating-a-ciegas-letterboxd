.class public final Lcom/scarlata/blind/Click;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;

.field public f:Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;
.field public b:Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;
.field public title:Landroid/widget/TextView;
.field public text:Landroid/widget/TextView;
.field public b1:Landroid/widget/TextView;
.field public b2:Landroid/widget/TextView;
.field public step:I

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/scarlata/blind/Click;->b2:Landroid/widget/TextView;
    if-ne p1, v0, :notcancel
    const/4 v1, 0x0
    iput v1, p0, Lcom/scarlata/blind/Click;->step:I
    iget-object v2, p0, Lcom/scarlata/blind/Click;->title:Landroid/widget/TextView;
    const-string v3, "Puntuación oculta"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    iget-object v2, p0, Lcom/scarlata/blind/Click;->text:Landroid/widget/TextView;
    const-string v3, "Registra la película para verla, o desvélala ahora si no te importa saber lo que opina la gente."
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    iget-object v2, p0, Lcom/scarlata/blind/Click;->b1:Landroid/widget/TextView;
    const-string v3, "Mostrar puntuación"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    return-void

    :notcancel
    iget v1, p0, Lcom/scarlata/blind/Click;->step:I
    if-nez v1, :reveal
    const/4 v1, 0x1
    iput v1, p0, Lcom/scarlata/blind/Click;->step:I
    iget-object v2, p0, Lcom/scarlata/blind/Click;->title:Landroid/widget/TextView;
    const-string v3, "¿Seguro?"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    iget-object v2, p0, Lcom/scarlata/blind/Click;->text:Landroid/widget/TextView;
    const-string v3, "La nota media puede condicionar lo que esperas de la película. No hay vuelta atrás."
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    iget-object v2, p0, Lcom/scarlata/blind/Click;->b1:Landroid/widget/TextView;
    const-string v3, "Sí, enséñamela"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    return-void

    :reveal
    iget-object v2, p0, Lcom/scarlata/blind/Click;->b:Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;
    invoke-virtual {v2}, Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v3
    const-string v1, "lbxr-r"
    invoke-virtual {v3, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    iget-object v1, p0, Lcom/scarlata/blind/Click;->f:Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;
    invoke-virtual {v1, v2}, Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;->updateFragment$app(Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)V
    return-void
.end method
