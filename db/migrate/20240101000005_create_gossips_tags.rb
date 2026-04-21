# Migration : création de la table de jointure `gossips_tags`
# Relation Many-to-Many entre Gossip et Tag (un gossip peut avoir plusieurs tags, un tag peut qualifier plusieurs gossips)
# Rails nomme la table de jointure en combinant les deux noms de modèles en ordre alphabétique
class CreateGossipsTags < ActiveRecord::Migration[7.1]

  def change

    # Crée la table de jointure sans clé primaire propre (id: false)
    # Rails gère cette table automatiquement via has_and_belongs_to_many
    create_table :gossips_tags, id: false do |t|

      # Clé étrangère vers la table `gossips` (le potin concerné)
      t.references :gossip, null: false, foreign_key: true

      # Clé étrangère vers la table `tags` (le tag associé)
      t.references :tag, null: false, foreign_key: true
    end

    # Index combiné pour éviter les doublons de liaison gossip-tag
    add_index :gossips_tags, [:gossip_id, :tag_id], unique: true
  end
end
