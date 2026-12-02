# BonAvant

> BonAvant aide chacun à ne plus gaspiller : il suffit de scanner le code-barres d'un produit pour suivre sa date de péremption et consulter ses informations nutritionnelles.

> **Point de départ du projet Flutter.**
> Lisez d'abord les [consignes](docs/consignes.md), puis suivez le [guide de démarrage](docs/demarrage.md).
> Complétez ensuite ce README en remplaçant **tous les passages entre crochets**, et supprimez ce bloc.

## Auteur

| Nom      | Prénom  | Compte GitHub                          |
| -------- | ------- | -------------------------------------- |
| Tiphonet | Raphaël | @Raphitpt(https://github.com/Raphitpt) |

## Présentation

**Problème ou besoin :** [Quel besoin l'application couvre-t-elle ?]

**Utilisateurs visés :** [Pour qui ?]

**Fonctionnalités principales :**

- [Fonctionnalité 1]
- [Fonctionnalité 2]
- [Fonctionnalité 3]

## Captures d'écran

| [Écran 1]                                 | [Écran 2]                                 | [Écran 3]                                 |
| ----------------------------------------- | ----------------------------------------- | ----------------------------------------- |
| ![[Écran 1]](docs/captures/[fichier].png) | ![[Écran 2]](docs/captures/[fichier].png) | ![[Écran 3]](docs/captures/[fichier].png) |

## Écrans

| Écran     | Rôle                          | Fichier                      |
| --------- | ----------------------------- | ---------------------------- |
| [Accueil] | [Ce que l'utilisateur y fait] | `lib/screens/[fichier].dart` |
| [Liste]   | [...]                         | `lib/screens/[fichier].dart` |
| [Détail]  | [...]                         | `lib/screens/[fichier].dart` |
| [...]     | [...]                         | `lib/screens/[fichier].dart` |

## API utilisée

- **Nom :** Open Food Facts (base de données collaborative et ouverte de produits alimentaires)
- **Documentation :** https://openfoodfacts.github.io/openfoodfacts-server/api/
- **Clé nécessaire :** Non. L'API est publique et gratuite, sans authentification.

| Méthode | Endpoint                                                | Utilisé dans                        |
| ------- | ------------------------------------------------------- | ----------------------------------- |
| GET     | `https://world.openfoodfacts.org/api/v3/product/{code}` | `lib/services/product_service.dart` |

La liste des produits est pour l'instant alimentée par des données de test (`lib/services/fake_product_service.dart`). L'écran de détail charge le produit complet (nutriments, allergènes, ingrédients) depuis l'API avec son code-barres.

## Architecture

```
lib/
├── main.dart                         # point d'entrée, MaterialApp et ChangeNotifierProvider
├── models/
│   └── product.dart                  # modèle Product, fromJson, couleur et logo du Nutri-Score
├── services/
│   ├── product_service.dart          # appel à l'API Open Food Facts (un produit par code-barres)
│   └── fake_product_service.dart     # données de test pour la liste
├── providers/
│   └── favorites_provider.dart       # état global des favoris
├── screens/
│   ├── home_screen.dart              # accueil : liste, bouton scanner, barre du bas avec favoris
│   ├── product_list_screen.dart      # liste des produits (chargement et erreurs)
│   ├── product_detail_screen.dart    # détail d'un produit chargé depuis l'API
│   └── scanner_screen.dart           # lecture du code-barres par la caméra
└── widgets/
    └── product.dart                  # ProductCard, carte d'un produit dans la liste
```

**État global :** `FavoritesProvider` (un `ChangeNotifier`, fourni à toute l'app par un `ChangeNotifierProvider` dans `main.dart`) garde en mémoire l'ensemble des codes-barres des produits favoris. Il expose `count`, `isFavorite(code)` et `toggle(code)`.

- `ProductDetailScreen` le **lit et le modifie** : l'étoile de la barre du haut ajoute ou retire le produit, et sa couleur dépend de l'état.
- `HomeScreen` le **lit** : la barre du bas affiche un badge avec le nombre de favoris.

Les favoris ne sont pas sauvegardés : ils sont vides à chaque lancement de l'app.

## Respect des exigences

| N°  | Exigence                             | Où dans le code              | Remarque                               |
| --- | ------------------------------------ | ---------------------------- | -------------------------------------- |
| E1  | 4 à 5 écrans minimum                 | [fichiers]                   | [nombre d'écrans]                      |
| E2  | Liste issue d'un webservice          | [fichier et widget]          | [gestion du chargement et des erreurs] |
| E3  | Écran de détail pour chaque élément  | [fichier]                    | [ce qui est passé à l'écran]           |
| E4  | État global avec Provider            | [fichier]                    | [données partagées]                    |
| E5  | Layouts                              | [écrans les plus travaillés] | [adaptation aux tailles d'écran]       |
| E6  | Stateful widget qui modifie le rendu | [fichier et widget]          | [ce qui change à l'écran]              |
| E7  | Navigation                           | [fichiers]                   | [données transmises]                   |

## Installation et lancement

Prérequis : Flutter 3.50.1.

```bash
git clone [URL de votre fork]
cd [dossier]
flutter pub get
flutter run
```

[Précisions éventuelles : appareil conseillé, clé d'API à fournir, compte de test...]

## Difficultés rencontrées

- [Difficulté et solution trouvée]
- [Difficulté et solution trouvée]

## Pistes d'amélioration

- [Ce que vous ajouteriez avec plus de temps]
