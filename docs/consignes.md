# Projet Flutter : consignes

Module **Programmation multiplateforme avec Flutter** (05FS06803).

## Le sujet

Vous réalisez **seul** une application Flutter **sur le thème de votre choix**.
L'application consomme une API publique (un webservice) et respecte les exigences ci-dessous.

Le projet est présenté lors d'une **soutenance**. Il donne lieu à **deux notes** : une note de code et une note de soutenance.

## Exigences

| N° | Exigence | Ce que l'on attend concrètement |
|----|----------|---------------------------------|
| E1 | Plusieurs écrans | 4 à 5 écrans différents au minimum (l'écran de liste et l'écran de détail comptent pour deux). |
| E2 | Liste issue d'un webservice | Une liste affichée à partir de données récupérées en HTTP sur une API, avec gestion du chargement et des erreurs. |
| E3 | Écran de détail | Un écran de détail accessible depuis **chaque** élément de la liste. |
| E4 | État global | Un état partagé entre plusieurs écrans (favoris, panier, filtres, profil...) géré avec **Provider**. |
| E5 | Layouts | Des écrans bien construits : aucune erreur de débordement, rendu correct sur un téléphone et sur un écran plus large. |
| E6 | Stateful widget | Au moins un `StatefulWidget` qui modifie un rendu graphique avec `setState` (compteur, bascule, sélection, formulaire...). |
| E7 | Navigation | Navigation entre les écrans avec passage de données (par exemple l'élément sélectionné vers l'écran de détail). |

## Contraintes techniques

- **Flutter 3.50.1** (dernière version stable) : tout le module se fait sur cette version. Le projet utilise le paquet `material_ui`, qui remplace `package:flutter/material.dart`, désormais déprécié.
- **Paquets fournis** : `http` pour les appels réseau, `provider` pour l'état global. Vous pouvez en ajouter d'autres si vous savez justifier leur usage.
- **API publique de votre choix**, différente de celle utilisée en cours (DummyJSON).
- **Structure du dossier `lib/` respectée** (voir ci-dessous).
- **`flutter analyze` sans erreur** : la vérification automatique de votre fork doit être verte.
- **Aucune clé d'API dans le dépôt** si votre API en demande une.

## Structure attendue

```
lib/
├── main.dart          point d'entrée, Provider(s) et MaterialApp
├── models/            classes de données et fromJson
├── services/          appels HTTP vers l'API
├── providers/         état global (ChangeNotifier)
├── screens/           un fichier par écran
└── widgets/           widgets réutilisables (cartes, boutons, tuiles...)
docs/
├── captures/          captures d'écran de l'application
└── maquettes/         maquettes ou croquis des écrans
test/
└── widget_test.dart
README.md              à compléter (voir le modèle)
```

Les dossiers `android/`, `ios/` et `web/` sont générés par `flutter create .` au démarrage (voir [demarrage.md](demarrage.md)) et doivent être commités.

## Rendu

- **Un fork par étudiant**, sur votre propre compte GitHub.
- **Des commits réguliers**, avec des messages clairs : l'historique montre l'avancement du projet.
- Le rendu correspond au **dernier commit de la branche `main`** à la date communiquée par l'intervenant.
- Le **README est entièrement complété** et les captures d'écran sont dans `docs/captures/`.

## Soutenance

- Démonstration de l'application en fonctionnement (émulateur, téléphone ou navigateur).
- Présentation du code : où et comment chaque exigence E1 à E7 est satisfaite.
- Vous savez expliquer l'ensemble de votre code et répondez aux questions.

Les modalités pratiques de la soutenance vous seront communiquées par l'intervenant.

## Idées d'API publiques sans clé

| API | Données | Documentation |
|-----|---------|---------------|
| Open Library | Livres, auteurs, couvertures | https://openlibrary.org/developers/api |
| PokeAPI | Pokémon, types, capacités | https://pokeapi.co/docs/v2 |
| Rick and Morty API | Personnages, lieux, épisodes | https://rickandmortyapi.com/documentation |
| Art Institute of Chicago | Œuvres d'art et images | https://api.artic.edu/docs/ |
| API Géo | Régions, départements, communes | https://geo.api.gouv.fr |
| Open Food Facts | Produits alimentaires | https://openfoodfacts.github.io/openfoodfacts-server/api/ |

Liste plus large : https://github.com/public-apis/public-apis
