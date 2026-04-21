# 🔥 Hot Gossip - Rails CRUD

> Application web de potins (gossips) développée avec Ruby on Rails 7.1.
> Projet pédagogique illustrant l'implémentation d'un **CRUD complet** (Create, Read, Update, Delete) sur plusieurs ressources imbriquées.

---

## 📋 Fonctionnalités

| Fonctionnalité | Détail |
|---|---|
| **CRUD Gossips** | Créer, lire, modifier et supprimer des potins |
| **CRUD Commentaires** | Ajouter, modifier et supprimer des commentaires imbriqués dans un gossip |
| **Page Utilisateur** | Profil public avec liste des gossips de l'auteur |
| **Page Ville** | Détail d'une ville avec tous ses gossips locaux |
| **Tags (Bonus)** | Système de catégorisation Many-to-Many |
| **Bootstrap 5** | Interface responsive et moderne via CDN |
| **Routes RESTful** | 100% basé sur `resources` Rails |

---

## 🏗️ Architecture des modèles

```
City ──< User ──< Gossip ──< Comment
                    │
                    └──<>── Tag   (Many-to-Many via gossips_tags)
```

---

## 🛠️ Prérequis

Avant de lancer le projet, assure-toi d'avoir installé :

| Outil | Version recommandée | Vérification |
|---|---|---|
| **Ruby** | 3.2.x | `ruby -v` |
| **Rails** | 7.1.x | `rails -v` |
| **SQLite3** | 3.x | `sqlite3 --version` |
| **Bundler** | 2.x | `bundle -v` |
| **Git** | Dernière version | `git --version` |

---

## 🚀 Installation et exécution

### 1. Cloner le dépôt

```bash
git clone https://github.com/TON_USERNAME/hot-gossip-rails-crud.git
cd hot-gossip-rails-crud
```

### 2. Installer les dépendances Ruby (gems)

```bash
bundle install
```

### 3. Créer la base de données, exécuter les migrations et peupler les données

```bash
rails db:create db:migrate db:seed
```

> Cette commande crée la base SQLite, crée toutes les tables et insère les données de démonstration (villes, utilisateurs, gossips, commentaires, tags).

### 4. Lancer le serveur de développement

```bash
rails server
```

> Par défaut, le serveur démarre sur `http://localhost:3000`

### 5. Ouvrir l'application dans le navigateur

Rends-toi sur : **`http://localhost:3000`**

---

## 💻 Exécution depuis VS Code

### Extensions VS Code recommandées

Installe ces extensions avant de travailler sur le projet :

| Extension | ID Marketplace | Utilité |
|---|---|---|
| **Ruby LSP** | `Shopify.ruby-lsp` | Autocomplétion, navigation et diagnostics Ruby |
| **ERB Helper Tags** | `rayhanw.erb-helper-tags` | Snippets et coloration pour les templates `.html.erb` |
| **endwise** | `kaiwood.endwise` | Fermeture automatique des blocs `do...end` et `def...end` en Ruby |
| **Rails** | `bung.vscode-rails` | Support Rails : générateurs, navigation entre fichiers MVC |
| **GitLens** | `eamodio.gitlens` | Historique Git enrichi dans l'éditeur |
| **SQLite Viewer** | `qwtel.sqlite-viewer` | Visualiser la base de données SQLite directement dans VS Code |
| **Prettier** | `esbenp.prettier-vscode` | Formatage automatique du code |
| **Path Intellisense** | `christian-kohler.path-intellisense` | Autocomplétion des chemins de fichiers |

### Installation rapide de toutes les extensions

Ouvre le terminal dans VS Code (`Ctrl+` `` ` ``) et colle :

```bash
code --install-extension Shopify.ruby-lsp
code --install-extension rayhanw.erb-helper-tags
code --install-extension kaiwood.endwise
code --install-extension bung.vscode-rails
code --install-extension eamodio.gitlens
code --install-extension qwtel.sqlite-viewer
code --install-extension esbenp.prettier-vscode
code --install-extension christian-kohler.path-intellisense
```

### Lancer le projet depuis le terminal intégré VS Code

1. Ouvre VS Code dans le dossier du projet :
   ```bash
   code .
   ```

2. Ouvre le terminal intégré : `Ctrl+` `` ` `` (ou `Affichage > Terminal`)

3. Lance le serveur :
   ```bash
   rails server
   ```

4. Clique sur le lien `http://localhost:3000` dans le terminal (VS Code le rend cliquable)

### Raccourcis utiles dans VS Code avec Ruby LSP

| Raccourci | Action |
|---|---|
| `F12` | Aller à la définition (méthode, classe) |
| `Shift+F12` | Voir toutes les références |
| `Ctrl+P` | Ouvrir rapidement un fichier par son nom |
| `Ctrl+Shift+P` | Palette de commandes |

---

## 📁 Structure du projet

```
hot-gossip-rails-crud/
├── app/
│   ├── controllers/
│   │   ├── application_controller.rb    # Contrôleur de base partagé
│   │   ├── gossips_controller.rb        # CRUD complet des potins
│   │   ├── comments_controller.rb       # CRUD des commentaires (imbriqués)
│   │   ├── users_controller.rb          # Profil utilisateur (show)
│   │   └── cities_controller.rb         # Page ville (show)
│   ├── models/
│   │   ├── city.rb                      # Modèle Ville (has_many :users)
│   │   ├── user.rb                      # Modèle Utilisateur
│   │   ├── gossip.rb                    # Modèle Potin (ressource centrale)
│   │   ├── comment.rb                   # Modèle Commentaire (imbriqué)
│   │   └── tag.rb                       # Modèle Tag (Many-to-Many)
│   └── views/
│       ├── layouts/
│       │   └── application.html.erb     # Layout principal (navbar, flash, footer)
│       ├── gossips/
│       │   ├── index.html.erb           # Liste de tous les gossips
│       │   ├── show.html.erb            # Détail d'un gossip + commentaires
│       │   ├── new.html.erb             # Formulaire de création
│       │   ├── edit.html.erb            # Formulaire de modification
│       │   └── _form.html.erb           # Partial partagé new/edit
│       ├── comments/
│       │   └── edit.html.erb            # Modification + suppression d'un commentaire
│       ├── users/
│       │   └── show.html.erb            # Profil public d'un utilisateur
│       └── cities/
│           └── show.html.erb            # Page d'une ville et ses gossips
├── config/
│   └── routes.rb                        # Routes RESTful de l'application
├── db/
│   ├── migrate/                         # Fichiers de migration de la base de données
│   └── seeds.rb                         # Données initiales de démonstration
└── Gemfile                              # Dépendances du projet
```

---

## 🔗 Routes disponibles

| Méthode HTTP | URL | Action | Description |
|---|---|---|---|
| GET | `/` | `gossips#index` | Page d'accueil — liste des gossips |
| GET | `/gossips/new` | `gossips#new` | Formulaire de création |
| POST | `/gossips` | `gossips#create` | Créer un gossip |
| GET | `/gossips/:id` | `gossips#show` | Détail d'un gossip |
| GET | `/gossips/:id/edit` | `gossips#edit` | Formulaire de modification |
| PATCH | `/gossips/:id` | `gossips#update` | Modifier un gossip |
| DELETE | `/gossips/:id` | `gossips#destroy` | Supprimer un gossip |
| POST | `/gossips/:id/comments` | `comments#create` | Ajouter un commentaire |
| GET | `/gossips/:id/comments/:id/edit` | `comments#edit` | Modifier un commentaire |
| PATCH | `/gossips/:id/comments/:id` | `comments#update` | Sauvegarder la modification |
| DELETE | `/gossips/:id/comments/:id` | `comments#destroy` | Supprimer un commentaire |
| GET | `/users/:id` | `users#show` | Profil d'un utilisateur |
| GET | `/cities/:id` | `cities#show` | Page d'une ville |

---

## 🧰 Commandes Rails utiles

```bash
# Voir toutes les routes de l'application
rails routes

# Ouvrir la console Rails (interagir avec les modèles en Ruby)
rails console

# Remettre la base de données à zéro et la repeupler
rails db:reset

# Lancer uniquement les seeds sans réinitialiser la BDD
rails db:seed
```

---

## 📚 Ressources pédagogiques

- [Rails Guides — Getting Started](https://guides.rubyonrails.org/getting_started.html)
- [Vidéo CRUD de Grafikart](https://www.grafikart.fr/)
- [Documentation Bootstrap 5](https://getbootstrap.com/docs/5.3/)
- [Bootstrap Icons](https://icons.getbootstrap.com/)

---

## 🎓 Contexte pédagogique

Projet réalisé dans le cadre de la formation **ETP4A — Semaine 6, Jour 3**.
Objectif : maîtriser l'implémentation d'un CRUD complet avec des ressources imbriquées en Ruby on Rails.

---

*Fait avec ❤️ et Ruby on Rails — The Big Project : Full CRUD*
