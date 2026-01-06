# État des Fonctionnalités (MVP)

Document de suivi de l'implémentation.

## ✅ Implémenté (Current State)

### Architecture
*   [x] Structure du projet Flutter (Clean Architecture simplifiée).
*   [x] Configuration des dépendances (`pubspec.yaml`).
*   [x] Documentation technique complète.

### Mobile (Frontend)
*   [x] **UI Dashboard** : Affichage basique du niveau dB.
*   [x] **Logique Audio (Squelette)** : Classe `AudioProcessor` prête avec simulation de données.
*   [x] **Base de Données Locale** : Schéma Drift (`RawLogs`, `DailySummaries`) défini.

### Backend (Cloudflare)
*   [x] **Worker API** : Endpoints `POST /sync` et `GET /stats`.
*   [x] **Base de Données Cloud** : Schéma D1 SQL (`users`, `summaries`).

---

## 🚧 À Implémenter (Backlog Immédiat)

### Phase 1 : Core Audio Réel
*   [ ] Remplacer la simulation `_simulateAudioInput` par `audio_streamer`.
*   [ ] Implémenter le filtre de pondération A (A-Weighting) réel.
*   [ ] Finaliser le calcul Leq (Moyenne glissante sur 1 min).

### Phase 2 : Background & Alertes
*   [ ] Configurer `flutter_background_service`.
*   [ ] Implémenter la détection de seuil en background.
*   [ ] Configurer les notifications locales.

### Phase 3 : UI & Navigation
*   [ ] Créer l'écran Historique (Graphiques `fl_chart`).
*   [ ] Créer l'écran Paramètres (Calibration, Seuils).
*   [ ] Intégrer la navigation `go_router`.

### Phase 4 : Sync & Auth
*   [ ] Connecter le client HTTP (`Dio`) au Worker Cloudflare.
*   [ ] Intégrer l'Authentification (Clerk ou Mock pour MVP).
*   [ ] Logique de synchronisation automatique (Job périodique).

### Phase 5 : Polish & Monetization
*   [ ] Intégrer `revenuecat_purchases_ui`.
*   [ ] Implémenter la génération de PDF (`pdf` package).
*   [ ] Icône de l'application et Splash Screen.
