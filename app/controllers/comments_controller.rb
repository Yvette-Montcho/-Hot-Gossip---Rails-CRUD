# app/controllers/comments_controller.rb — Contrôleur pour les commentaires de potins
# Les commentaires sont imbriqués dans les gossips : /gossips/:gossip_id/comments/...
# Actions disponibles : create, edit, update, destroy
class CommentsController < ApplicationController

  # Charge le gossip parent avant toutes les actions
  # params[:gossip_id] provient de l'imbrication dans routes.rb
  before_action :set_gossip

  # Charge le commentaire spécifique pour les actions nécessitant son ID
  before_action :set_comment, only: [:edit, :update, :destroy]

  # ─── CREATE : ajoute un commentaire à un gossip ───────────────────────────
  # POST /gossips/:gossip_id/comments
  def create
    # Construit un nouveau commentaire lié au gossip parent
    @comment = @gossip.comments.new(comment_params)

    # Assigne l'auteur du commentaire (utilisateur anonyme pour l'instant)
    @comment.user = current_user

    if @comment.save
      # Succès : redirige vers la page show du gossip avec ancre vers les commentaires
      redirect_to @gossip, notice: "Commentaire ajouté avec succès !"
    else
      # Échec : réaffiche la page show du gossip avec le formulaire de commentaire en erreur
      @comments = @gossip.comments.includes(:user).order(created_at: :asc)  # Recharge la liste des commentaires
      @tags     = Tag.all.order(:name)  # Recharge les tags pour l'affichage de la page show
      render "gossips/show", status: :unprocessable_entity  # Réaffiche la vue show du gossip
    end
  end

  # ─── EDIT : affiche le formulaire de modification d'un commentaire ─────────
  # GET /gossips/:gossip_id/comments/:id/edit
  def edit
    # `@comment` et `@gossip` sont déjà chargés par les before_action
    # La vue edit affiche un formulaire pré-rempli avec le texte actuel du commentaire
  end

  # ─── UPDATE : traite la modification d'un commentaire ─────────────────────
  # PATCH/PUT /gossips/:gossip_id/comments/:id
  def update
    if @comment.update(comment_params)
      # Succès : redirige vers le gossip parent
      redirect_to @gossip, notice: "Commentaire modifié avec succès !"
    else
      # Échec : réaffiche le formulaire d'édition avec les erreurs
      render :edit, status: :unprocessable_entity
    end
  end

  # ─── DESTROY : supprime un commentaire ────────────────────────────────────
  # DELETE /gossips/:gossip_id/comments/:id
  def destroy
    @comment.destroy  # Supprime le commentaire de la base de données

    # Redirige vers la page show du gossip parent
    redirect_to @gossip, notice: "Commentaire supprimé.", status: :see_other
  end

  # ─── Méthodes privées ─────────────────────────────────────────────────────
  private

  # Charge le gossip parent via l'ID dans l'URL (params[:gossip_id])
  def set_gossip
    @gossip = Gossip.find(params[:gossip_id])  # Lève RecordNotFound si le gossip est introuvable
  end

  # Charge le commentaire spécifique via son ID (params[:id])
  def set_comment
    @comment = @gossip.comments.find(params[:id])  # Recherche dans le scope du gossip pour la sécurité
  end

  # Strong Parameters : seul le champ `content` est autorisé pour un commentaire
  def comment_params
    params.require(:comment).permit(:content)
  end
end
