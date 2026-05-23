# NovaTech Port

**Application Flutter de suivi des équipements portuaires** — Test technique NovaTech Mauritania

**Dépôt GitHub :** [https://github.com/AliDev2205/novatech_port](https://github.com/AliDev2205/novatech_port)

---

## Conformité au cahier des charges

| # | Exigence NovaTech | Statut | Implémentation |
|---|-------------------|--------|----------------|
| 1 | Liste d'équipements (STS Crane, RTG, Forklift) avec statuts *Disponible*, *En panne*, *En maintenance* | ✅ | 6 équipements préchargés · `lib/providers/equipment_provider.dart` · `lib/models/equipment_model.dart` |
| 2 | Changer le statut avec un **simple tap** | ✅ | Tap sur une carte → `cycleStatus()` · `lib/widgets/equipment_card.dart` |
| 3 | **Notification locale** au passage en *En panne* | ✅ | `NotificationService.showBreakdownAlert()` · `lib/services/notification_service.dart` |
| 4 | Fonctionnement **hors ligne** | ✅ | Persistance **Hive** · `lib/storage/storage_service.dart` |
| 5 | Interface propre — couleurs **#002855** et **#0096D6** | ✅ | `AppColors.navy` / `AppColors.blue` · `lib/core/constants.dart` |
| 6 | Code partagé sur **GitHub** | ✅ | [AliDev2205/novatech_port](https://github.com/AliDev2205/novatech_port) |

### Parcours de démonstration (≈ 2 min)

1. Lancer l'app → la liste des 6 équipements s'affiche avec leurs statuts.
2. **Tap** sur un équipement jusqu'à le passer en **En panne** → une notification locale apparaît.
3. Fermer complètement l'app, la rouvrir → les statuts sont conservés (mode hors ligne).
4. Observer le header et le dashboard aux couleurs marine / bleu demandées.

---

## Aperçu des fonctionnalités

### Cœur métier (test technique)

- **Liste** : STS Crane ×2, RTG ×2, Forklift ×2
- **Statuts** : Disponible → En maintenance → En panne → Disponible (cycle au tap)
- **Notification** : alerte automatique à chaque passage en *En panne*
- **Offline** : données sauvegardées localement (Hive), sans connexion internet requise
- **UI** : dashboard professionnel, palette navy `#002855` et bleu `#0096D6`

### Fonctionnalités additionnelles

- Splash screen animé (~5 s)
- KPI : taux de disponibilité + cartes Disponibles / Maintenance / En panne
- Filtres par statut (chips)
- **Long press** sur une carte → choix manuel du statut (bottom sheet)
- Thème **clair** (par défaut) et **sombre** (bouton dans le header)
- Typographie **Sora** (Google Fonts), animations discrètes (`flutter_animate`)
- Notification optionnelle en *En maintenance* (en plus de l'exigence *En panne*)

---

## Architecture

```
lib/
├── core/
│   └── constants.dart           # Couleurs, thème, typo Sora, espacements
├── models/
│   ├── equipment_model.dart     # Modèle + enums Hive
│   └── equipment_model.g.dart   # Adapters Hive
├── services/
│   └── notification_service.dart
├── providers/
│   ├── equipment_provider.dart  # StateNotifier + stats
│   └── theme_provider.dart      # Clair / sombre
├── storage/
│   └── storage_service.dart     # CRUD Hive offline
├── screens/
│   ├── splash_screen.dart
│   └── home_screen.dart
├── widgets/
│   ├── equipment_card.dart
│   ├── stats_dashboard.dart
│   └── status_badge.dart
└── main.dart
```

---

## Stack technique

| Package | Rôle |
|---------|------|
| `flutter_riverpod` | State management |
| `hive` + `hive_flutter` | Stockage offline |
| `flutter_local_notifications` | Notifications locales |
| `google_fonts` | Police Sora |
| `flutter_animate` | Animations UI |
| `intl` | Dates en français (`fr_FR`) |

---

## Design system

```dart
// Couleurs demandées (test technique)
AppColors.navy  = #002855
AppColors.blue  = #0096D6

// Statuts
AppColors.success   = #12B76A  // Disponible
AppColors.warning   = #F79009  // En maintenance
AppColors.danger    = #F04438  // En panne

// UI claire
AppColors.background = #F4F7FB
AppColors.card       = #FFFFFF
```

---

## Installation & lancement

### Prérequis

- Flutter SDK ≥ 3.0
- Android Studio / VS Code + émulateur ou appareil physique
- Pour les notifications : **autoriser les notifications** au premier lancement (Android 13+)

### Cloner et lancer

```bash
git clone https://github.com/AliDev2205/novatech_port.git
cd novatech_port
flutter pub get
flutter run
```

### Publier / mettre à jour le dépôt

```bash
git init
git add .
git commit -m "NovaTech Port - test technique Flutter"
git branch -M main
git remote add origin https://github.com/AliDev2205/novatech_port.git
git push -u origin main
```

> Si le dépôt distant existe déjà : `git remote set-url origin https://github.com/AliDev2205/novatech_port.git` puis `git push -u origin main`.

### Régénérer les adapters Hive (optionnel)

Les fichiers `.g.dart` sont déjà inclus. Pour les régénérer après modification du modèle :

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## Permissions Android

Configurées dans `android/app/src/main/AndroidManifest.xml` :

- `POST_NOTIFICATIONS` (Android 13+)
- `RECEIVE_BOOT_COMPLETED`
- `VIBRATE`

**Gradle** : core library desugaring activé pour `flutter_local_notifications` (`android/app/build.gradle.kts`).

---

## Interactions utilisateur

| Action | Comportement |
|--------|--------------|
| **Tap** sur une carte | Cycle du statut : Disponible → Maintenance → En panne → Disponible |
| **Long press** | Bottom sheet pour choisir le statut directement |
| **Filtres** | Afficher Tous / Disponibles / Maintenance / En panne |
| **Icône lune/soleil** (header) | Basculer thème clair / sombre |
| **Icône info** (header) | Rappel des gestes et version |

---

## Choix techniques

- **Riverpod** : state typé, providers dérivés pour les statistiques (KPI réactifs).
- **Hive** : stockage local rapide, typé, adapté au mode hors ligne sans API.
- **Architecture légère** : séparation models / providers / services / UI, sans sur-ingénierie.

---

## Auteur

**Alimi** — Candidature NovaTech Mauritania · 2026

*Dépôt : [github.com/AliDev2205/novatech_port](https://github.com/AliDev2205/novatech_port)*
