# config/routes.rb — Définit toutes les routes HTTP de l'application (RESTful)
# Rails utilise le style REST : chaque ressource a 7 actions standard (index, show, new, create, edit, update, destroy)
Rails.application.routes.draw do

  # Route racine : redirige "/" vers la liste des gossips (action index du GossipsController)
  root "gossips#index"

  # Ressource :gossips — génère les 7 routes CRUD pour les potins
  # Elle imbrique :comments car un commentaire appartient toujours à un gossip
  resources :gossips do

    # Commentaires imbriqués dans les gossips : /gossips/:gossip_id/comments/...
    # On n'expose que les actions nécessaires (pas d'index ni de show propre)
    resources :comments, only: [:create, :edit, :update, :destroy]
  end

  # Ressource :users — uniquement la page show (profil public d'un utilisateur)
  # On n'implémente pas la création/modification d'utilisateurs dans ce sprint
  resources :users, only: [:show]

  # Ressource :cities — uniquement la page show (détail d'une ville et ses gossips)
  resources :cities, only: [:show]
end
