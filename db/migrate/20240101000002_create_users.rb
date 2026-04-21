# Migration : création de la table `users` en base de données
# Un utilisateur est rattaché à une ville et peut écrire des gossips et des commentaires
class CreateUsers < ActiveRecord::Migration[7.1]

  def change

    # Crée la table `users` avec toutes ses colonnes
    create_table :users do |t|

      # Prénom de l'utilisateur
      t.string :first_name, null: false, limit: 50

      # Nom de famille de l'utilisateur
      t.string :last_name, null: false, limit: 50

      # Courte biographie / description de l'utilisateur
      t.text :description

      # Adresse e-mail unique (identifiant de contact)
      t.string :email, null: false

      # Âge de l'utilisateur
      t.integer :age

      # Clé étrangère vers la table `cities` : chaque utilisateur appartient à une ville
      # `null: false` : un utilisateur doit toujours avoir une ville associée
      t.references :city, null: false, foreign_key: true

      # Timestamps automatiques Rails
      t.timestamps
    end

    # Index unique sur l'email pour éviter les doublons
    add_index :users, :email, unique: true
  end
end
