# db/seeds.rb — Données initiales pour peupler la base de données en développement
# Exécuter avec : rails db:seed
# Réinitialiser et repeupler : rails db:reset (drop + create + migrate + seed)

# ─── Nettoyage des données existantes ───────────────────────────────────────
# On supprime dans l'ordre inverse des dépendances pour éviter les violations de clés étrangères
puts "Nettoyage de la base de données..."
Comment.destroy_all    # Supprime tous les commentaires
Gossip.destroy_all     # Supprime tous les gossips (et leurs liaisons avec les tags)
Tag.destroy_all        # Supprime tous les tags
User.destroy_all       # Supprime tous les utilisateurs
City.destroy_all       # Supprime toutes les villes

# ─── Création des villes ─────────────────────────────────────────────────────
puts "Création des villes..."

# Chaque ville est créée avec le helper `create!` (lève une exception si la validation échoue)
paris     = City.create!(name: "Paris")          # Capitale de la France
lyon      = City.create!(name: "Lyon")           # Deuxième grande ville
marseille = City.create!(name: "Marseille")      # Ville phocéenne du sud
bordeaux  = City.create!(name: "Bordeaux")       # Capitale de l'Aquitaine
lille     = City.create!(name: "Lille")          # Ville du nord industriel

# ─── Création des utilisateurs ───────────────────────────────────────────────
puts "Création des utilisateurs..."

# Utilisateur anonyme : utilisé par défaut pour les gossips/commentaires sans auteur identifié
anonymous = User.create!(
  first_name:  "Anonyme",                        # Prénom générique
  last_name:   "Utilisateur",                    # Nom générique
  description: "Utilisateur anonyme du système", # Description système
  email:       "anonymous@gossip.com",           # Email système (unique)
  age:         0,                                 # Âge non renseigné
  city:        paris                              # Rattaché à Paris par défaut
)

# Utilisateur 1 — Alice, journaliste parisienne
alice = User.create!(
  first_name:  "Alice",
  last_name:   "Dupont",
  description: "Journaliste passionnée par les potins locaux et les histoires de quartier.",
  email:       "alice.dupont@gossip.com",
  age:         28,
  city:        paris                              # Alice habite à Paris
)

# Utilisateur 2 — Bob, entrepreneur lyonnais
bob = User.create!(
  first_name:  "Bob",
  last_name:   "Martin",
  description: "Entrepreneur ambitieux avec un penchant pour les rumeurs d'affaires.",
  email:       "bob.martin@gossip.com",
  age:         35,
  city:        lyon                               # Bob habite à Lyon
)

# Utilisateur 3 — Clara, artiste marseillaise
clara = User.create!(
  first_name:  "Clara",
  last_name:   "Bernard",
  description: "Artiste bohème qui adore les histoires colorées du vieux port.",
  email:       "clara.bernard@gossip.com",
  age:         24,
  city:        marseille                          # Clara habite à Marseille
)

# Utilisateur 4 — David, avocat bordelais
david = User.create!(
  first_name:  "David",
  last_name:   "Leclerc",
  description: "Avocat discret mais toujours au courant des meilleures affaires de la ville.",
  email:       "david.leclerc@gossip.com",
  age:         42,
  city:        bordeaux                           # David habite à Bordeaux
)

# Utilisateur 5 — Eva, étudiante lilloise
eva = User.create!(
  first_name:  "Eva",
  last_name:   "Petit",
  description: "Étudiante en sociologie, fascinée par les dynamiques sociales et les ragots.",
  email:       "eva.petit@gossip.com",
  age:         21,
  city:        lille                              # Eva habite à Lille
)

# ─── Création des tags ────────────────────────────────────────────────────────
puts "Création des tags..."

# Dix tags thématiques pour catégoriser les gossips
tag_scandale   = Tag.create!(name: "Scandale")      # Révélations choquantes
tag_romance    = Tag.create!(name: "Romance")        # Histoires d'amour
tag_politique  = Tag.create!(name: "Politique")      # Affaires politiques
tag_business   = Tag.create!(name: "Business")       # Monde des affaires
tag_people     = Tag.create!(name: "People")         # Célébrités et personnalités
tag_sport      = Tag.create!(name: "Sport")          # Monde sportif
tag_culture    = Tag.create!(name: "Culture")        # Arts, musique, cinéma
tag_tech       = Tag.create!(name: "Tech")           # Nouvelles technologies
tag_famille    = Tag.create!(name: "Famille")        # Histoires familiales
tag_insolite   = Tag.create!(name: "Insolite")       # Anecdotes incroyables

# ─── Création des gossips ─────────────────────────────────────────────────────
puts "Création des gossips..."

# Gossip 1 — Scandale politique parisien
gossip1 = Gossip.create!(
  title:   "Le maire en vacances pendant la crise",                    # Titre accrocheur
  content: "Des sources internes révèlent que le maire de Paris aurait pris une semaine de vacances en Toscane au plus fort de la crise du logement. Photos à l'appui, notre correspondant confirme l'info.",
  user:    alice                                                        # Alice est l'auteure
)
gossip1.tags = [tag_scandale, tag_politique]                           # Deux tags associés

# Gossip 2 — Romance entre deux PDG
gossip2 = Gossip.create!(
  title:   "Romance secrète entre deux PDG concurrents",
  content: "On m'a soufflé dans le creux de l'oreille que les dirigeants de deux entreprises rivales auraient été aperçus en tête-à-tête romantique au Grand Véfour. L'amour serait-il plus fort que la concurrence ?",
  user:    bob
)
gossip2.tags = [tag_romance, tag_business]                             # Tags romance et business

# Gossip 3 — Artiste marseillaise et son secret
gossip3 = Gossip.create!(
  title:   "L'artiste du Vieux-Port cache un talent inattendu",
  content: "Clara Bernard, connue pour ses installations artistiques controversées, serait en réalité une ex-championne de boxe thaïlandaise. Ses œuvres prendraient alors un tout autre sens...",
  user:    clara
)
gossip3.tags = [tag_people, tag_insolite, tag_sport]                   # Trois tags associés

# Gossip 4 — Affaire juridique bordelaise
gossip4 = Gossip.create!(
  title:   "Le grand château vitivinicole sous enquête",
  content: "Un célèbre domaine viticole de Bordeaux ferait l'objet d'une enquête fiscale discrète. Notre source juridique, qui souhaite garder l'anonymat, confirme que des irrégularités auraient été détectées lors d'un contrôle de routine.",
  user:    david
)
gossip4.tags = [tag_scandale, tag_business]                            # Scandale dans le business

# Gossip 5 — Tech à Lille
gossip5 = Gossip.create!(
  title:   "La startup lilloise lève 50M€ en secret",
  content: "Une jeune pousse de l'intelligence artificielle basée à Lille aurait finalisé une levée de fonds record sans aucun communiqué de presse. L'équipe resterait muette mais les rumeurs parlent d'un rachat imminent par un géant américain.",
  user:    eva
)
gossip5.tags = [tag_tech, tag_business]                                # Tech et business

# Gossip 6 — Insolite parisien
gossip6 = Gossip.create!(
  title:   "Un crocodile dans les catacombes ?",
  content: "Des explorateurs urbains affirment avoir aperçu un reptile de taille respectable dans les galeries souterraines sous le 14e arrondissement. La Mairie aurait dépêché une équipe discrète pour vérifier l'information sans en alerter le public.",
  user:    alice
)
gossip6.tags = [tag_insolite]                                          # Purement insolite

# ─── Création des commentaires ────────────────────────────────────────────────
puts "Création des commentaires..."

# Commentaires sur le gossip 1 (maire en vacances)
Comment.create!(content: "J'ai vu ses photos sur Instagram moi aussi ! Scandaleux.", gossip: gossip1, user: bob)
Comment.create!(content: "C'est normal, les fonctionnaires ont aussi droit aux vacances.", gossip: gossip1, user: clara)
Comment.create!(content: "Je confirme, une amie qui travaille à la mairie m'en a parlé.", gossip: gossip1, user: eva)

# Commentaires sur le gossip 2 (romance PDG)
Comment.create!(content: "Amour ou stratégie de fusion-acquisition ? Je vote pour les deux !", gossip: gossip2, user: alice)
Comment.create!(content: "Le Véfour n'est pas exactement discret pour un rendez-vous secret...", gossip: gossip2, user: david)

# Commentaires sur le gossip 3 (artiste-boxeuse)
Comment.create!(content: "J'avais remarqué quelque chose d'athlétique dans sa démarche !", gossip: gossip3, user: bob)
Comment.create!(content: "Art et combat, ça va ensemble mieux qu'on ne le croit.", gossip: gossip3, user: eva)

# Commentaires sur le gossip 4 (château bordelais)
Comment.create!(content: "Le vin de ce château a toujours eu un goût suspect, si vous voyez ce que je veux dire.", gossip: gossip4, user: alice)

# Commentaires sur le gossip 5 (startup lilloise)
Comment.create!(content: "50 millions ! J'aurais dû rester à Lille plutôt que de monter à Paris.", gossip: gossip5, user: alice)
Comment.create!(content: "J'ai eu un entretien là-bas le mois dernier. L'ambiance était très... discrète.", gossip: gossip5, user: bob)

# Commentaires sur le gossip 6 (crocodile)
Comment.create!(content: "Les catacombes ont toujours été mystérieuses, ça ne m'étonne pas !", gossip: gossip6, user: clara)
Comment.create!(content: "C'est probablement un varan de Komodo échappé d'un appartement huppé du 16e.", gossip: gossip6, user: david)

# ─── Résumé ──────────────────────────────────────────────────────────────────
puts ""
puts "✅ Seed terminé avec succès !"
puts "   #{City.count} villes"       # Affiche le nombre de villes créées
puts "   #{User.count} utilisateurs" # Affiche le nombre d'utilisateurs créés
puts "   #{Tag.count} tags"          # Affiche le nombre de tags créés
puts "   #{Gossip.count} gossips"    # Affiche le nombre de gossips créés
puts "   #{Comment.count} commentaires" # Affiche le nombre de commentaires créés
