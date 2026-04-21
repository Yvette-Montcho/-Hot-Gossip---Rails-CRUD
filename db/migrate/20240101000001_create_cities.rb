# Migration : création de la table `cities` en base de données
# Une ville regroupe des utilisateurs et, indirectement, leurs gossips
class CreateCities < ActiveRecord::Migration[7.1]

  # Méthode `change` : Rails sait l'exécuter dans les deux sens (up / rollback)
  def change

    # Crée la table `cities` avec ses colonnes
    create_table :cities do |t|

      # Nom de la ville (obligatoire, limité à 100 caractères)
      t.string :name, null: false, limit: 100

      # Timestamps automatiques : `created_at` et `updated_at` gérés par Rails
      t.timestamps
    end

    # Index sur le nom pour accélérer les recherches par nom de ville
    add_index :cities, :name, unique: true
  end
end
