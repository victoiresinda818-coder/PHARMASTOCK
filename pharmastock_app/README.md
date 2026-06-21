# PharmaStock
Une Application mobile de gestion de dépôt pharmaceutique — Pointe-Noire, République du Congo


## Présentation du projet
PharmaStock est une application mobile développée dans le cadre d'un projet académique à l'ECAM de Pointe-Noire. Elle permet aux agents d'un dépôt pharmaceutique de gérer les stocks de médicaments : réception, scan des codes-barres, recherche par numéro de lot, et suivi des alertes de péremption.

L'application fonctionne en mode connecté avec synchronisation vers un serveur central.


## Ce que fait l'application

Le projet est divisé en deux parties :

**Backend (API) — Dossier backend/**
- Serveur Node.js avec Express qui expose une API REST
- Connexion à une base de données PostgreSQL
- Gestion de l'authentification par code PIN
- Endpoints pour les produits, les mouvements de stock et les alertes

**Frontend Mobile — Dossier pharmastock_app/**
- Application Flutter avec 4 écrans fonctionnels
- Écran de login avec clavier PIN sécurisé
- Dashboard avec statistiques et alertes en temps réel
- Moteur de recherche par nom de médicament ou numéro de lot
- Scanner de codes-barres via la caméra du téléphone



## Comment démarrer le projet

### Prérequis
- Node.js installé
- PostgreSQL avec la base PHARMASTOCK créée
- Flutter SDK installé
- Android Studio

### Backend
```bash
cd backend
npm install
node index.js
```
Le serveur démarre sur http://localhost:3000

### Application Flutter
```bash
cd pharmastock_app
flutter pub get
flutter run
```



## Routes API
| Méthode | Route | Description |
|---------|-------|-------------|
| POST | `/api/auth/login` | Connexion par PIN |
| GET | `/api/produits` | Liste des médicaments |
| GET | `/api/produits/search?q=` | Recherche |
| GET | `/api/produits/scan/:lot` | Scan code-barres |
| GET | `/api/mouvements` | Historique |

---

## Code couleur
Conformément au cahier des charges :
- Rouge — Périmé ou rupture de stock
- Orange — Périme dans moins de 3 mois
- Vert — Conforme, stock suffisant
- Bleu — Chaîne du froid 2-8°C
- Gris — Température ambiante



## Comptes de test
| Nom | PIN |
|-----|-----|
| SINDA Victoire| 2011 |
| MAKAYA Luc | 0211 |



## La Structure du projet


## Les Technologies utilisées
- Frontend : Flutter (Dart) — Architecture MVVM
- Backend : Node.js + Express.js
- Base de données : PostgreSQL
- Communication : API REST



## Equipe projet

**MOA (Maître d'Ouvrage)**
- Client : Mr Webster
- Objectif : Gestion des stocks d'un dépôt pharmaceutique

**MOE (Maître d'Oeuvre)**
- Développeuse : SINDA Victoire
- Ecole : ECAM Pointe-Noire, République du Congo
- Filière : Génie Informatique et Intelligence Artificielle
- Année academique: 2025-2026
- Licence 2