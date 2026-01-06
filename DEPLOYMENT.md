# Guide de Déploiement

Ce document détaille les étapes pour créer les ressources et déployer l'application.

## 1. Backend (Cloudflare)

Nous utilisons **Cloudflare Workers** (Compute) et **D1** (Database SQL).

### A. Création des Ressources

1.  **Installer Wrangler**
    ```bash
    npm install -g wrangler
    wrangler login
    ```

2.  **Créer la Base de Données D1**
    ```bash
    wrangler d1 create noise-app-db
    ```
    *   Copiez le `database_id` retourné par cette commande.

3.  **Configurer `wrangler.toml`**
    Ouvrez `backend/wrangler.toml` et remplacez `REPLACE_WITH_REAL_ID` par votre ID.

4.  **Initialiser le Schéma SQL**
    ```bash
    cd backend
    wrangler d1 execute noise-app-db --file=./schema.sql
    ```
    *   *Optionnel (Local)* : Pour tester en local, ajoutez `--local`.

### B. Déploiement du Worker

```bash
cd backend
wrangler deploy
```
*   L'URL de l'API s'affichera (ex: `https://noise-app-worker.<votre-subdomain>.workers.dev`).
*   **Important** : Mettre à jour la constante `API_BASE_URL` dans le code Flutter (`lib/src/core/services/api_client.dart` à créer) avec cette URL.

---

## 2. Mobile (iOS / Android)

### A. Configuration

1.  **Identifiants d'Application**
    *   Android: `android/app/build.gradle` -> `applicationId "com.example.noisemonitor"`
    *   iOS: `ios/Runner.xcodeproj` -> Bundle Identifier.

2.  **Variables d'Environnement**
    *   Créer un fichier `.env` à la racine (ne pas commiter).
    *   Ajouter : `REVENUECAT_API_KEY=...`, `API_URL=...`.
    *   Utiliser `flutter_dotenv` pour les charger.

### B. Build & Release

#### Android (Google Play)
1.  **Signer l'application** : Créer un Keystore (`keytool ...`).
2.  **Configurer `key.properties`** dans `android/`.
3.  **Générer l'App Bundle (.aab)**
    ```bash
    flutter build appbundle --release
    ```
4.  **Uploader** sur Google Play Console (Production ou Test Interne).

#### iOS (App Store)
1.  **Certificats** : Créer un certificat de distribution sur Apple Developer Account.
2.  **Générer l'Archive (.ipa)**
    ```bash
    flutter build ipa --release
    ```
3.  **Uploader** via **Transporter** (macOS) ou Xcode.

### C. Vérifications Store

*   **Privacy Policy** : Fournir une URL (hébergée sur le Worker ou GitHub Pages).
*   **Microphone Usage** : Vérifier que le message de permission est clair ("Mesure du bruit ambiant").
