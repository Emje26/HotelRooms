# HotelRooms

Application de réservation de chambres d'hôtel développée en Ruby on Rails 7.

## 🚀 Stack technique

- **Backend**: Ruby on Rails 7.1 (MVC)
- **Database**: PostgreSQL
- **Frontend**: Hotwire (Turbo + Stimulus), SCSS
- **Background Jobs**: Sidekiq + Redis
- **Tests**: RSpec, FactoryBot, Capybara

## 📋 Prérequis

- Ruby 3.2.2
- PostgreSQL 14+
- Redis 7+
- Node.js 18+ (pour les assets)

## 🛠️ Installation

```bash
# Cloner le repository
git clone https://github.com/Emje26/HotelRooms.git
cd HotelRooms

# Installer les dépendances
bundle install

# Configurer l'environnement
cp .env.example .env
# Éditer .env avec vos valeurs

# Créer la base de données
rails db:create db:migrate db:seed

# Lancer le serveur
bin/dev
```

## 🧪 Tests

```bash
# Lancer tous les tests
bundle exec rspec

# Lancer avec coverage
COVERAGE=true bundle exec rspec

# Lancer un fichier spécifique
bundle exec rspec spec/models/booking_spec.rb
```

## 📁 Structure du projet

```
app/
├── controllers/     # Controllers REST
├── models/          # Modèles ActiveRecord
├── views/           # Templates ERB
├── services/        # Services métier
├── jobs/            # Background jobs
├── mailers/         # Emails
└── javascript/      # Stimulus controllers
```

## 🔑 Modèles principaux

- **User**: Utilisateurs (guests & admins)
- **Hotel**: Établissements hôteliers
- **Room**: Chambres d'hôtel
- **Booking**: Réservations
- **Review**: Avis clients
- **Amenity**: Équipements

## 🛣️ Routes principales

| Route | Description |
|-------|-------------|
| `GET /hotels` | Liste des hôtels |
| `GET /hotels/:id` | Détail d'un hôtel |
| `GET /hotels/:hotel_id/rooms` | Chambres d'un hôtel |
| `POST /bookings` | Créer une réservation |
| `GET /bookings` | Mes réservations |

## 👥 Équipe

- Lead Dev: [Votre nom]

## 📄 License

MIT License
