# app/models/gossip.rb — Modèle ActiveRecord représentant un potin (gossip)
# Ressource centrale du projet : un gossip a un auteur, des commentaires et des tags
class Gossip < ApplicationRecord

  # Association : un gossip appartient à un utilisateur (son auteur — relation N-1)
  belongs_to :user

  # Association : un gossip possède plusieurs commentaires (relation 1-N)
  # `dependent: :destroy` : si le gossip est supprimé, ses commentaires le sont aussi
  has_many :comments, dependent: :destroy

  # Association Many-to-Many avec Tag via la table de jointure `gossips_tags`
  # `has_and_belongs_to_many` ne nécessite pas de modèle intermédiaire explicite
  has_and_belongs_to_many :tags

  # ─── Validations ──────────────────────────────────────────────────────────
  validates :title,   presence: true, length: { maximum: 200 }  # Titre obligatoire, max 200 chars
  validates :content, presence: true                              # Contenu obligatoire

  # ─── Délégation ───────────────────────────────────────────────────────────
  # `delegate` permet d'appeler gossip.city directement au lieu de gossip.user.city
  delegate :city, to: :user, allow_nil: true  # Délègue la méthode `city` à l'utilisateur associé
end
