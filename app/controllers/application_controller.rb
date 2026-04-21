# app/controllers/application_controller.rb — Contrôleur de base dont héritent tous les autres
# Tout code écrit ici est disponible dans TOUS les contrôleurs de l'application
class ApplicationController < ActionController::Base

  # ─── Méthodes privées partagées ───────────────────────────────────────────
  private

  # Retourne l'utilisateur anonyme : utilisé comme auteur par défaut pour les gossips et commentaires
  # Dans une vraie application, cette méthode retournerait l'utilisateur connecté (current_user via Devise)
  def current_user
    @current_user ||= User.find_by(email: "anonymous@gossip.com")  # Recherche l'utilisateur anonyme en BDD
  end

  # Rend `current_user` accessible dans toutes les vues via un helper
  helper_method :current_user
end
