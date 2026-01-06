# Plan de Test

Stratégie pour valider le MVP avant la soumission.

## 1. Tests Unitaires (Automatisés)

À exécuter via `flutter test`.

*   **Logique Audio (Mock)** :
    *   Vérifier que la conversion RMS -> dB est mathématiquement correcte.
    *   Vérifier que le calcul Leq (moyenne énergétique) est correct sur un set de données connu.
*   **Base de Données (Drift)** :
    *   Vérifier l'insertion de `RawLogs`.
    *   Vérifier l'unicité de `DailySummaries` (upsert).
*   **Backend Worker** :
    *   Tester `POST /sync` avec des payloads valides et invalides.
    *   Tester le calcul de `exposure_over_80db_min`.

## 2. Tests d'Intégration (Manuel / Device)

### Module Audio
*   [ ] **Silence** : Mettre le téléphone dans une boite insonorisée (ou sous un oreiller). Vérifier que les dB chutent (< 40dB).
*   [ ] **Bruit** : Parler fort ou claquer des mains. Vérifier le pic instantané.
*   [ ] **Calibration** : Comparer avec un autre sonomètre (ou une autre app fiable) et ajuster l'offset.

### Module Background
*   [ ] **Verrouillage** : Lancer le monitoring, verrouiller l'écran. Attendre 5 min. Déverrouiller. Vérifier que le graph a des données pour ces 5 min.
*   [ ] **Alerte** : Générer un bruit > 80dB pendant 10s (avec un haut-parleur). Vérifier la notification locale.
*   [ ] **Kill App** : (Android) Vérifier si le service survit ou redémarre (si configuré en Sticky).

### Module Données & Sync
*   [ ] **Persistence** : Redémarrer le téléphone. Vérifier que l'historique est toujours là.
*   [ ] **Sync Cloud** : Cliquer sur "Force Sync". Vérifier dans la table D1 (via Dashboard Cloudflare) que la ligne du jour est apparue.

### Module UI/UX
*   [ ] **Thème** : Tester Light et Dark mode.
*   [ ] **Permissions** : Refuser le micro au premier lancement. Vérifier le message d'erreur et le bouton "Ouvrir Paramètres".

## 3. Crash Testing
*   Laisser l'app tourner toute la nuit (8h). Vérifier le crash log et la batterie (objectif < 10% usage).
