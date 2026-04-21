# app/models/comment.rb — Modèle ActiveRecord représentant un commentaire de potin
# Un commentaire est toujours lié à un gossip précis et à son auteur (utilisateur)
class Comment < ApplicationRecord

  # Association : un commentaire appartient à un gossip (relation N-1)
  # La clé étrangère `gossip_id` est dans la table `comments`
  belongs_to :gossip

  # Association : un commentaire appartient à un utilisateur (son auteur — relation N-1)
  # La clé étrangère `user_id` est dans la table `comments`
  belongs_to :user

  # ─── Validations ──────────────────────────────────────────────────────────
  validates :content, presence: true  # Le texte du commentaire est obligatoire
end
