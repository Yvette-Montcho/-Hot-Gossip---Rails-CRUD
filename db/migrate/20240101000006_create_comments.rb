# Migration : création de la table `comments` en base de données
# Un commentaire est lié à un gossip et à son auteur (utilisateur)
class CreateComments < ActiveRecord::Migration[7.1]

  def change

    # Crée la table `comments`
    create_table :comments do |t|

      # Texte du commentaire (obligatoire)
      t.text :content, null: false

      # Clé étrangère vers `gossips` : le potin sur lequel porte le commentaire
      # `dependent: :destroy` sera géré côté modèle pour supprimer les commentaires avec le gossip
      t.references :gossip, null: false, foreign_key: true

      # Clé étrangère vers `users` : l'auteur du commentaire
      t.references :user, null: false, foreign_key: true

      # Timestamps automatiques Rails
      t.timestamps
    end
  end
end
