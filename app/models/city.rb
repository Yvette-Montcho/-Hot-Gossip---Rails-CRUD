# app/models/city.rb — Modèle ActiveRecord représentant une ville
# Une ville regroupe des utilisateurs ; ses gossips sont accessibles indirectement via ses habitants
class City < ApplicationRecord

  # Association : une ville possède plusieurs utilisateurs (relation 1-N)
  # `dependent: :destroy` : si la ville est supprimée, ses utilisateurs sont aussi supprimés
  has_many :users, dependent: :destroy

  # Association : une ville possède indirectement des gossips via ses utilisateurs
  # `through: :users` permet d'écrire city.gossips sans jointure manuelle
  has_many :gossips, through: :users

  # ─── Validations ──────────────────────────────────────────────────────────
  # Le nom est obligatoire et doit être unique (pas deux villes avec le même nom)
  validates :name, presence: true, uniqueness: { case_sensitive: false }, length: { maximum: 100 }
end
