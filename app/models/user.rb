# app/models/user.rb — Modèle ActiveRecord représentant un utilisateur
# Un utilisateur habite dans une ville, rédige des gossips et peut commenter
class User < ApplicationRecord

  # Association : un utilisateur appartient à une ville (relation N-1)
  # La clé étrangère `city_id` est dans la table `users`
  belongs_to :city

  # Association : un utilisateur a rédigé plusieurs gossips (relation 1-N)
  # `dependent: :destroy` : supprime les gossips si l'utilisateur est supprimé
  has_many :gossips, dependent: :destroy

  # Association : un utilisateur a posté plusieurs commentaires (relation 1-N)
  # `dependent: :destroy` : supprime les commentaires si l'utilisateur est supprimé
  has_many :comments, dependent: :destroy

  # ─── Validations ──────────────────────────────────────────────────────────
  validates :first_name, presence: true, length: { maximum: 50 }  # Prénom obligatoire
  validates :last_name,  presence: true, length: { maximum: 50 }  # Nom obligatoire
  validates :email,      presence: true, uniqueness: true          # Email unique et obligatoire
  validates :age,        numericality: { only_integer: true, greater_than_or_equal_to: 0 }, allow_nil: true  # Âge positif

  # ─── Méthodes d'instance ─────────────────────────────────────────────────
  # Retourne le nom complet de l'utilisateur (prénom + nom)
  def full_name
    "#{first_name} #{last_name}"  # Concaténation des deux champs
  end
end
