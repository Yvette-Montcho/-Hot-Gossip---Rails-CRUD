# app/controllers/users_controller.rb — Contrôleur pour les profils utilisateurs
# Uniquement l'action show : affichage du profil public d'un utilisateur
class UsersController < ApplicationController

  # ─── SHOW : affiche le profil d'un utilisateur ────────────────────────────
  # GET /users/:id
  def show
    # Charge l'utilisateur avec ses associations pour éviter les requêtes N+1
    # `includes(:city)` : charge la ville en même temps
    # `includes(gossips: :comments)` : charge les gossips et leurs commentaires
    @user = User.includes(:city, gossips: :comments).find(params[:id])

    # Récupère les gossips de l'utilisateur, triés du plus récent au plus ancien
    @gossips = @user.gossips.includes(:comments, :tags).order(created_at: :desc)
  end
end
