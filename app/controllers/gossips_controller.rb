# app/controllers/gossips_controller.rb — Contrôleur CRUD complet pour les potins
# Gère les 7 actions RESTful : index, show, new, create, edit, update, destroy
class GossipsController < ApplicationController

  # Filtre before_action : charge le gossip avant les actions show, edit, update, destroy
  # Évite la répétition de Gossip.find(params[:id]) dans chaque action
  before_action :set_gossip, only: [:show, :edit, :update, :destroy]

  # ─── INDEX : liste tous les gossips ────────────────────────────────────────
  # GET /gossips
  def index
    # Récupère tous les gossips, du plus récent au plus ancien
    # `includes` évite le problème N+1 : charge les associations en une seule requête SQL
    @gossips = Gossip.includes(:user, :comments, :tags).order(created_at: :desc)
  end

  # ─── SHOW : affiche un gossip précis ───────────────────────────────────────
  # GET /gossips/:id
  def show
    # `@gossip` est déjà chargé par before_action :set_gossip

    # Charge tous les commentaires du gossip avec leurs auteurs (évite N+1)
    @comments = @gossip.comments.includes(:user).order(created_at: :asc)

    # Nouveau commentaire vide pour le formulaire d'ajout de commentaire
    @comment = Comment.new

    # Charge tous les tags disponibles pour le formulaire de sélection
    @tags = Tag.all.order(:name)
  end

  # ─── NEW : affiche le formulaire de création ───────────────────────────────
  # GET /gossips/new
  def new
    @gossip = Gossip.new            # Gossip vide pour initialiser le formulaire
    @tags   = Tag.all.order(:name)  # Liste de tous les tags pour le select
  end

  # ─── CREATE : traite la soumission du formulaire de création ───────────────
  # POST /gossips
  def create
    # Construit un nouveau gossip avec les paramètres filtrés (strong parameters)
    @gossip = Gossip.new(gossip_params)

    # Assigne l'auteur : l'utilisateur anonyme (simulant un utilisateur connecté)
    @gossip.user = current_user

    # Tente de sauvegarder le gossip en base de données
    if @gossip.save
      # Succès : redirige vers la page show du gossip créé avec un message flash
      redirect_to @gossip, notice: "Potin créé avec succès !"
    else
      # Échec de validation : réaffiche le formulaire avec les erreurs
      @tags = Tag.all.order(:name)  # Recharge les tags pour le formulaire
      render :new, status: :unprocessable_entity
    end
  end

  # ─── EDIT : affiche le formulaire de modification ──────────────────────────
  # GET /gossips/:id/edit
  def edit
    # `@gossip` est déjà chargé par before_action :set_gossip
    @tags = Tag.all.order(:name)  # Charge les tags pour le select du formulaire d'édition
  end

  # ─── UPDATE : traite la soumission du formulaire de modification ────────────
  # PATCH/PUT /gossips/:id
  def update
    # Tente de mettre à jour le gossip avec les nouveaux paramètres
    if @gossip.update(gossip_params)
      # Succès : redirige vers la page show du gossip mis à jour
      redirect_to @gossip, notice: "Potin mis à jour avec succès !"
    else
      # Échec de validation : réaffiche le formulaire d'édition avec les erreurs
      @tags = Tag.all.order(:name)  # Recharge les tags pour le formulaire
      render :edit, status: :unprocessable_entity
    end
  end

  # ─── DESTROY : supprime un gossip ──────────────────────────────────────────
  # DELETE /gossips/:id
  def destroy
    # Supprime le gossip et ses commentaires associés (grâce à dependent: :destroy dans le modèle)
    @gossip.destroy

    # Redirige vers la liste des gossips avec un message de confirmation
    redirect_to gossips_path, notice: "Potin supprimé.", status: :see_other
  end

  # ─── Méthodes privées ─────────────────────────────────────────────────────
  private

  # Charge le gossip depuis la BDD via l'ID de l'URL — utilisé par before_action
  def set_gossip
    @gossip = Gossip.find(params[:id])  # Lève une ActiveRecord::RecordNotFound si absent
  end

  # Strong Parameters : liste blanche des paramètres autorisés à la masse-assignation
  # `tag_ids: []` permet d'assigner plusieurs tags (tableau d'IDs) au gossip
  def gossip_params
    params.require(:gossip).permit(:title, :content, tag_ids: [])  # Seuls ces champs sont acceptés
  end
end
