# Noise Monitoring MVP

Application mobile Local-First de monitoring du bruit ambiant (iOS/Android) avec synchronisation Cloudflare.

## 🚀 Démarrage Rapide

### Pré-requis
*   [Flutter SDK](https://docs.flutter.dev/get-started/install) (>= 3.2.0)
*   [Node.js](https://nodejs.org/) (pour le backend)
*   [Wrangler](https://developers.cloudflare.com/workers/wrangler/install-and-update/) (CLI Cloudflare)

### Installation

1.  **Cloner le projet**
    ```bash
    git clone <repository_url>
    cd noise_meter_app
    ```

2.  **Installer les dépendances Mobile**
    ```bash
    flutter pub get
    ```

3.  **Installer les dépendances Backend**
    ```bash
    cd backend
    npm install
    ```

4.  **Lancer l'application (Mode Debug)**
    ```bash
    # Revenir à la racine
    cd ..
    flutter run
    ```

## 📂 Structure du Projet

*   `lib/` : Code source Flutter.
    *   `src/features/` : Modules fonctionnels (Audio, Dashboard, etc.).
    *   `src/core/` : Base de données, Services, Utils.
*   `backend/` : Code du Cloudflare Worker et Schema D1.

## 📚 Documentation

*   [DEPLOYMENT.md](DEPLOYMENT.md) : Guide de mise en production (Cloud & Stores).
*   [TEST_PLAN.md](TEST_PLAN.md) : Stratégie de test.
*   [FEATURES_STATUS.md](FEATURES_STATUS.md) : État d'avancement du MVP.
