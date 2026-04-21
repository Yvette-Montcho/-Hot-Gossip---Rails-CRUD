# Migration : création de la table `tags` en base de données
# Un tag est une étiquette thématique attachée à un ou plusieurs gossips
class CreateTags < ActiveRecord::Migration[7.1]

  def change

    # Crée la table `tags`
    create_table :tags do |t|

      # Nom du tag (ex. : "Scandale", "Romance", "Politique") — doit être unique
      t.string :name, null: false, limit: 50

      # Timestamps automatiques Rails
      t.timestamps
    end

    # Index unique : deux tags ne peuvent pas avoir le même nom
    add_index :tags, :name, unique: true
  end
end
