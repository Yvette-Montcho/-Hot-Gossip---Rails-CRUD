# app/models/tag.rb — Modèle ActiveRecord représentant un tag thématique
# Un tag est une étiquette qui peut qualifier plusieurs gossips (relation Many-to-Many)
class Tag < ApplicationRecord

  # Association Many-to-Many avec Gossip via la table de jointure `gossips_tags`
  # Un même tag peut être associé à de nombreux gossips
  has_and_belongs_to_many :gossips

  # ─── Validations ──────────────────────────────────────────────────────────
  validates :name, presence: true, uniqueness: { case_sensitive: false }, length: { maximum: 50 }  # Nom unique et obligatoire
end
