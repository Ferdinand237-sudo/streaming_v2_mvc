# Activité 1 — Version 2 : émissions de streaming en architecture MVC

Application Flutter qui affiche une grille d'émissions de streaming, ouvre une page de détail (animation Hero) avec une liste de diffusions aléatoires, et propose une barre de navigation inférieure (Accueil, Recherche, Profil). Bonus : recherche par nom ou chaîne, et favoris (cœur sur la page de détail).

## Arborescence

```
lib/
├── main.dart                      # assemble l'app : crée le contrôleur, le passe à HomePage
├── models/                        # MODÈLE : données + règles métier (aucun import Flutter)
│   ├── emission.dart              # Emission (id, nom, chaîne, image, catégorie) + validation
│   └── diffusion.dart             # Diffusion (numéro, date, durée) + formatage lisible
├── services/                      # MODÈLE (accès aux données / logique métier)
│   ├── emission_service.dart      # source des émissions (données simulées, remplaçable par une API)
│   └── diffusion_generator.dart   # génération aléatoire des diffusions
├── controllers/                   # CONTRÔLEUR
│   └── emission_controller.dart   # coordination + ValueNotifier observables
└── views/                         # VUE : widgets d'affichage uniquement
    ├── home_page.dart             # écran principal + navigation
    ├── grille_emissions.dart      # grille réactive (responsive_grid)
    ├── carte_emission.dart        # carte d'une émission (purement visuelle)
    └── detail_page.dart           # écran de détail
test/
├── modele_controleur_test.dart    # tests unitaires du modèle et du contrôleur
└── widget_test.dart               # test de l'interface et de la navigation
docs/schema_mvc.png                # schéma des échanges entre les couches
```

## Répartition des responsabilités

**Modèle** (`models/`, `services/`). Il décrit les données (`Emission`, `Diffusion`) et porte les règles métier : validation (un nom ou une chaîne ne peut pas être vide, une durée doit être positive), formatage de la date (`jj/mm/aaaa`) et de la durée (`45 min`, `1 h 05`), génération des diffusions aléatoires triées de la plus récente à la plus ancienne. Aucun fichier du modèle n'importe Flutter : il ne connaît ni `BuildContext` ni `setState`.

**Contrôleur** (`EmissionController`). Il fait le lien entre la vue et le modèle :
- `loadEmissions()` charge les émissions depuis `EmissionService` ;
- `getEmissions()` retourne la liste ;
- `onEmissionSelected(emission)` prépare l'ouverture du détail (génère les diffusions) et retourne l'émission choisie, sans faire de `Navigator` ;
- `getDiffusions(emission)` fournit les diffusions, générées une seule fois par émission ;
- `toggleFavori()` / `estFavori()` et `rechercher(texte)` pour les bonus.

Il expose des données observables : `ValueNotifier<List<Emission>> emissionsVisibles` et `ValueNotifier<Set<String>> favoris`. Il n'importe que `flutter/foundation.dart` (pour `ValueNotifier`), jamais `material.dart`.

**Vue** (`views/`). Les widgets affichent ce qu'ils reçoivent et remontent les actions :
- `CarteEmission` reçoit une `Emission` et un `onTap` ;
- `GrilleEmissions` reçoit une liste et un callback ;
- `HomePage` écoute `emissionsVisibles` avec `ValueListenableBuilder`, transmet les clics au contrôleur puis fait elle-même le `Navigator.push` ;
- `DetailPage` reçoit l'émission et ses diffusions déjà prêtes et n'effectue aucun calcul.

## Schéma des échanges

![Schéma MVC](docs/schema_mvc.png)

```mermaid
flowchart LR
  V[Vue<br/>HomePage, GrilleEmissions,<br/>CarteEmission, DetailPage]
  C[Contrôleur<br/>EmissionController]
  M[Modèle<br/>Emission, Diffusion,<br/>EmissionService, DiffusionGenerator]
  V -- "1. action (clic, recherche, favori)" --> C
  C -- "2. demande les données" --> M
  M -- "3. objets Emission / Diffusion" --> C
  C -- "4. notifie (ValueNotifier)" --> V
```

## Exécuter l'application

Prérequis : Flutter 3.x installé (`flutter doctor` sans erreur), un émulateur ou un téléphone branché.

```bash
git clone https://github.com/Ferdinand237-sudo/streaming_v2_mvc.git
cd streaming_v2_mvc
flutter pub get
flutter run
```

Les images se trouvent dans `assets/images/` (déclarées dans `pubspec.yaml`). Ce sont des images d'exemple : vous pouvez les remplacer par vos propres photos en gardant les mêmes noms de fichiers.

## Tester l'application

```bash
flutter test
```

- `modele_controleur_test.dart` vérifie le modèle (validation, formatage, tri des diffusions) et le contrôleur (chargement, sélection, favoris, recherche), sans aucun widget : c'est ce que permet la séparation MVC.
- `widget_test.dart` vérifie que l'accueil s'affiche et qu'un appui sur une émission ouvre le détail avec 5 diffusions.

Test manuel : toucher une carte (transition Hero), toucher le cœur (il se remplit, et reste rempli si on revient sur l'émission), utiliser la loupe en haut à gauche pour filtrer (essayer « radio 4 »).

## Compilation continue

GitHub Actions exécute `flutter analyze`, `flutter test` et compile l'APK Android
en mode release à chaque push sur `main`/`master` et à chaque pull request.
L'APK compilé est disponible dans les artefacts du workflow.
