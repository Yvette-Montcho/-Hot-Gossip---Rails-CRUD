# app/controllers/cities_controller.rb — Contrôleur pour les pages de villes
# Uniquement l'action show : affichage du profil d'une ville avec ses gossips locaux
class CitiesController < ApplicationController

  # ─── SHOW : affiche le détail d'une ville ─────────────────────────────────
  # GET /cities/:id
  def show
    # Charge la ville avec ses utilisateurs et leurs gossips en une seule requête groupée
    @city = City.find(params[:id])

    # Récupère tous les gossips écrits par les habitants de cette ville
    # `through: :users` est défini dans le modèle City (has_many :gossips, through: :users)
    @gossips = @city.gossips.includes(:user, :comments, :tags).order(created_at: :desc)
  end
end
