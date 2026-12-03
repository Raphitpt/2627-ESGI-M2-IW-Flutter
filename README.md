# BonAvant

> BonAvant aide chacun à ne plus gaspiller : il suffit de scanner le code-barres d'un produit pour suivre sa date de péremption et consulter ses informations nutritionnelles.

Application en ligne : https://raphitpt.github.io/BonAvant/

## Auteur

| Nom      | Prénom  | Compte GitHub                           |
| -------- | ------- | --------------------------------------- |
| Tiphonet | Raphaël | [@Raphitpt](https://github.com/Raphitpt) |

## Présentation

**Problème ou besoin :** beaucoup de produits alimentaires sont jetés parce qu'on oublie leur date de péremption au fond du frigo ou du placard. BonAvant garde ces dates, signale ce qui va périmer et mesure le gaspillage réel.

**Utilisateurs visés :** toute personne qui fait ses courses et veut réduire son gaspillage alimentaire, seule ou en famille.

**Fonctionnalités principales :**

- **Scan d'un code-barres** avec la caméra (avec un bip de confirmation), puis ajout du produit au suivi avec sa **date de péremption** et son **lieu de rangement** (frigo, congélateur, placard).
- **Liste de suivi** triée par date de péremption, avec un statut coloré (pas périmé, dernier jour, périmé) et le nombre de jours restants.
- **Glissement d'une carte** pour dire si le produit a été **mangé** (vers la droite) ou **jeté** (vers la gauche), avec un bouton pour annuler.
- **Bilan anti-gaspillage** : produits mangés, jetés, taux de gaspillage et historique.
- **Détail d'un produit** chargé depuis l'API Open Food Facts (Nutri-Score, nutriments, allergènes, ingrédients) et **favoris**.
- Interface en français, thème clair et thème sombre.

## Captures d'écran

Les captures sont à placer dans `docs/captures/` avec les noms ci-dessous.

| Accueil (suivi)                            | Ajout d'un produit                       | Bilan                                |
| ------------------------------------------ | ---------------------------------------- | ------------------------------------ |
| ![Accueil](docs/captures/accueil.png)      | ![Ajout](docs/captures/ajout.png)        | ![Bilan](docs/captures/bilan.png)    |

| Détail d'un produit                        | Scanner                                  | Favoris                              |
| ------------------------------------------ | ---------------------------------------- | ------------------------------------ |
| ![Détail](docs/captures/detail.png)        | ![Scanner](docs/captures/scanner.png)    | ![Favoris](docs/captures/favoris.png) |

## Écrans

| Écran | Rôle | Fichier |
| ----- | ---- | ------- |
| Accueil | Coquille de l'application : trois onglets (suivi, bilan, favoris), bouton de scan et barre de navigation avec le nombre de favoris | `lib/screens/home_screen.dart` |
| Liste de suivi | Produits suivis, triés par date de péremption, avec glissement mangé ou jeté | `lib/screens/product_list_screen.dart` |
| Scanner | Lecture du code-barres avec la caméra, le code est renvoyé à l'accueil | `lib/screens/scanner_screen.dart` |
| Ajout | Confirme le produit (chargé depuis l'API), choix du lieu et de la date de péremption, enregistrement | `lib/screens/add_tracking_screen.dart` |
| Détail | Informations complètes du produit depuis l'API, étoile de favori | `lib/screens/product_detail_screen.dart` |
| Bilan | Produits mangés et jetés, taux de gaspillage, historique | `lib/screens/stats_screen.dart` |
| Favoris | Produits mis en favori, rechargés depuis l'API | `lib/screens/favorites_screen.dart` |

## API utilisée

- **Nom :** Open Food Facts (base de données collaborative et ouverte de produits alimentaires)
- **Documentation :** https://openfoodfacts.github.io/openfoodfacts-server/api/
- **Clé nécessaire :** Non. L'API est publique et gratuite, sans authentification.

| Méthode | Endpoint | Utilisé dans |
| ------- | -------- | ------------ |
| GET | `https://world.openfoodfacts.org/api/v3/product/{code}` | `lib/services/product_service.dart` |

Cet endpoint est appelé à trois endroits : l'écran d'ajout (nom et image du produit scanné), l'écran de détail (fiche complète) et chaque ligne de l'écran des favoris.

## Architecture

```
lib/
├── main.dart                          # point d'entrée : MultiProvider et MaterialApp (thèmes, langue)
├── database/
│   ├── app_database.dart              # base locale Drift : requêtes et migrations (version 3)
│   └── tables/
│       └── tracked_products.dart      # table des produits suivis
├── models/
│   ├── product.dart                   # produit de l'API : fromJson, couleur et logo du Nutri-Score
│   └── tracked_product.dart           # produit suivi : jours restants, statut de péremption, lieu
├── services/
│   └── product_service.dart           # appel à l'API Open Food Facts
├── providers/
│   ├── favorites_provider.dart        # favoris (en mémoire)
│   └── tracking_provider.dart         # produits suivis, mangés, jetés et statistiques
├── screens/                           # un fichier par écran (voir le tableau plus haut)
├── theme/
│   └── app_theme.dart                 # thèmes clair et sombre
└── widgets/
    ├── product.dart                   # ProductCard : carte d'un produit de l'API
    └── tracked_product_card.dart      # carte d'un produit suivi (glissement mangé ou jeté)
```

**État global :** trois objets fournis à toute l'application par un `MultiProvider` dans `main.dart`.

- `AppDatabase` (un `Provider`) : la base de données locale, créée une seule fois et fermée à l'arrêt de l'application.
- `TrackingProvider` (un `ChangeNotifier`) : écoute la base et expose les produits suivis (`items`), l'historique (`closed`), le nombre de produits mangés et jetés et le taux de gaspillage. Il propose `add`, `consume`, `waste` et `reopen` (annuler). L'écran de liste, le bilan et la carte le lisent ou le modifient.
- `FavoritesProvider` (un `ChangeNotifier`) : les codes-barres des favoris, avec `count`, `isFavorite` et `toggle`. L'écran de détail le modifie, l'accueil (badge) et l'écran des favoris le lisent. Les favoris ne sont pas sauvegardés : ils sont vides à chaque lancement.

**Base de données :** les produits suivis sont enregistrés avec Drift (SQLite). Un produit n'est jamais supprimé quand on le glisse : son statut passe à `consumed` ou `wasted` avec une date de clôture, ce qui alimente le bilan. Les migrations ajoutent les colonnes `status` et `closedAt` (version 2) puis `location` (version 3) sans perdre les données existantes.

## Paquets ajoutés

| Paquet | Pourquoi |
| ------ | -------- |
| `drift`, `drift_flutter`, `path_provider` | Enregistrer le suivi dans une base locale, sur mobile comme sur le web |
| `mobile_scanner` | Lire les codes-barres avec la caméra |
| `audioplayers` | Jouer le bip après un scan |
| `flutter_svg` | Afficher les logos Nutri-Score, fournis en SVG par Open Food Facts |
| `flutter_localizations` | Passer le calendrier et les textes Material en français |
| `drift_dev`, `build_runner` | Générer le code de la base (fichier `app_database.g.dart`, commité) |
| `flutter_launcher_icons` | Générer les icônes de l'application à partir du logo |

## Respect des exigences

| N° | Exigence | Où dans le code | Remarque |
| -- | -------- | --------------- | -------- |
| E1 | 4 à 5 écrans minimum | `lib/screens/` | 7 écrans : accueil, liste de suivi, scanner, ajout, détail, bilan, favoris |
| E2 | Liste issue d'un webservice | `lib/screens/favorites_screen.dart` (`_FavoriteTile`) | Chaque favori est chargé en HTTP depuis Open Food Facts, avec indicateur de chargement et message d'erreur. La liste de suivi de l'accueil, elle, vient de la base locale. |
| E3 | Écran de détail pour chaque élément | `lib/screens/product_detail_screen.dart` | Accessible depuis chaque ligne de la liste de suivi et des favoris. On lui passe un `Product` (son code-barres) et il recharge la fiche complète depuis l'API. |
| E4 | État global avec Provider | `lib/providers/tracking_provider.dart`, `lib/providers/favorites_provider.dart` | Produits suivis, historique et statistiques partagés entre l'accueil, la liste, le bilan et la carte. Favoris partagés entre le détail, l'accueil et l'écran des favoris. |
| E5 | Layouts | `lib/screens/add_tracking_screen.dart`, `lib/screens/stats_screen.dart` | Sur grand écran, le contenu est centré et limité à 560 px de large au lieu de s'étirer. |
| E6 | Stateful widget qui modifie le rendu | `lib/screens/add_tracking_screen.dart`, `lib/screens/home_screen.dart` | Le choix du lieu (puces) et de la date change l'affichage et active le bouton Enregistrer. L'onglet actif de l'accueil change le contenu et le bouton de scan. |
| E7 | Navigation | `lib/screens/home_screen.dart`, `lib/screens/product_list_screen.dart` | Le scanner renvoie le code-barres à l'accueil, qui ouvre l'écran d'ajout avec ce code. La liste ouvre le détail avec le produit sélectionné. |

## Installation et lancement

Prérequis : Flutter 3.50.1.

```bash
git clone https://github.com/Raphitpt/2627-ESGI-M2-IW-Flutter.git
cd 2627-ESGI-M2-IW-Flutter
flutter pub get
flutter run
```

- Aucune clé d'API n'est nécessaire.
- Le scan par caméra est fiable sur un **téléphone** ; sur ordinateur, une webcam lit mal les codes-barres imprimés.
- Pour le web : `flutter run -d chrome`. La base de données utilise les fichiers `web/sqlite3.wasm` et `web/drift_worker.js`, déjà présents dans le dépôt.
- Si vous modifiez une table de `lib/database/`, régénérez le code avec `dart run build_runner build`.
- Le site est publié sur GitHub Pages à chaque push sur `main` (`.github/workflows/deploy.yml`).

## Difficultés rencontrées

- **La base de données sur le web :** Drift a besoin d'un fichier WebAssembly et d'un worker à servir avec le site, et utilise un stockage de repli quand le navigateur ne fournit pas certaines fonctions. Solution : copier `sqlite3.wasm` et `drift_worker.js` dans `web/` et les déclarer dans `DriftWebOptions`.
- **Faire évoluer la base sans perdre les données :** ajouter le statut puis le lieu de rangement obligeait à modifier la table. Solution : une migration par version avec `addColumn` (jamais de modification d'une migration déjà utilisée) et une valeur par défaut pour les lignes existantes.
- **La langue du calendrier :** `flutter_localizations` et `material_ui` définissent tous deux `GlobalMaterialLocalizations`, d'où un conflit de noms. Solution : masquer celui de `flutter_localizations` à l'import.
- **La publication sur GitHub Pages :** l'application est servie dans un sous-dossier, ce qui donne une page blanche sans le bon `--base-href`. Solution : un workflow qui le déduit du nom du dépôt. Après une mise à jour, le service worker de Flutter peut aussi afficher l'ancienne version tant que le cache n'est pas vidé.
- **La recherche d'un produit par son nom :** l'API v2 d'Open Food Facts ne sait pas chercher un mot dans un nom, et cette fonction n'était de toute façon pas utile (il faut scanner le produit pour saisir une date). Elle a été abandonnée au profit du scan.

## Pistes d'amélioration

- Proposer une **recette** à partir des produits qui vont bientôt périmer, avec un modèle d'IA qui tourne sur l'appareil (Flutter Edge AI).
- Des **notifications** la veille de la péremption (mobile).
- **Lire la date de péremption** avec la caméra au lieu de la saisir.
- Filtrer la liste par lieu de rangement, et limiter le bilan au mois en cours.
- Sauvegarder les favoris dans la base de données.
