# Gemfile — déclare toutes les dépendances (gems) du projet Rails
# Ruby on Rails version 7.1 : framework web MVC utilisé pour ce projet
source "https://rubygems.org"            # Dépôt officiel des gems Ruby

ruby "3.2.0"                             # Version de Ruby requise pour ce projet

# ─── Framework principal ────────────────────────────────────────────────────
gem "rails", "~> 7.1.0"                  # Le framework Rails lui-même (version 7.1.x)

# ─── Base de données ────────────────────────────────────────────────────────
gem "sqlite3", "~> 1.4"                  # Adaptateur SQLite3 : BDD légère, idéale en développement

# ─── Serveur web ────────────────────────────────────────────────────────────
gem "puma", ">= 5.0"                     # Serveur HTTP Puma : rapide et concurrent

# ─── Assets & JavaScript ────────────────────────────────────────────────────
gem "importmap-rails"                    # Gestion des modules JavaScript via import maps (sans bundler)
gem "turbo-rails"                        # Turbo Drive / Frames / Streams pour des pages réactives sans JS custom
gem "stimulus-rails"                     # Stimulus.js : framework JS léger pour comportements côté client
gem "sprockets-rails"                    # Pipeline d'assets CSS/JS de Rails (Sprockets)

# ─── Templates HTML ─────────────────────────────────────────────────────────
gem "jbuilder"                           # Génération de réponses JSON depuis des vues .jbuilder

# ─── Performance ────────────────────────────────────────────────────────────
gem "bootsnap", require: false           # Accélère le démarrage Rails en mettant en cache les fichiers Ruby

# ─── Groupes d'environnement ────────────────────────────────────────────────
group :development, :test do
  gem "debug", platforms: %i[mri mingw x64_mingw]  # Débogueur Ruby interactif (breakpoints, inspection)
  gem "byebug"                                       # Alternative de débogage avec la commande `byebug`
end

group :development do
  gem "web-console"                      # Console Rails interactive directement dans le navigateur (dev only)
  gem "error_highlight", ">= 0.4.0"     # Mise en évidence précise des erreurs dans le terminal
end

group :test do
  gem "capybara"                         # Tests d'intégration simulant les interactions utilisateur dans le browser
  gem "selenium-webdriver"               # Pilote Selenium pour les tests avec un vrai navigateur
end
