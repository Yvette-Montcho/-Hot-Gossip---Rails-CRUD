# Migration : création de la table `gossips` (potins) en base de données
# Un gossip est rédigé par un utilisateur et peut recevoir des commentaires et des tags
class CreateGossips < ActiveRecord::Migration[7.1]

  def change

    # Crée la table `gossips`
    create_table :gossips do |t|

      # Titre accrocheur du potin (obligatoire)
      t.string :title, null: false, limit: 200

      # Corps du texte du potin (contenu complet, longue chaîne)
      t.text :content, null: false

      # Clé étrangère vers `users` : l'auteur du potin
      # Si l'utilisateur est supprimé, ses gossips sont aussi supprimés (cascade dans le modèle)
      t.references :user, null: false, foreign_key: true

      # Timestamps automatiques Rails
      t.timestamps
    end
  end
end
