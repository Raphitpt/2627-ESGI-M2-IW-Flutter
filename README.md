# [Nom de l'application]

> [Une phrase qui résume l'application : à qui elle sert et ce qu'elle permet de faire.]

> **Point de départ du projet Flutter.**
> Lisez d'abord les [consignes](docs/consignes.md), puis suivez le [guide de démarrage](docs/demarrage.md).
> Complétez ensuite ce README en remplaçant **tous les passages entre crochets**, et supprimez ce bloc.

## Équipe

| Nom | Prénom | Compte GitHub | Principales contributions |
|-----|--------|---------------|---------------------------|
| [Nom] | [Prénom] | [@compte] | [Écrans, services, état global...] |
| [Nom] | [Prénom] | [@compte] | [Écrans, services, état global...] |

## Présentation

**Problème ou besoin :** [Quel besoin l'application couvre-t-elle ?]

**Utilisateurs visés :** [Pour qui ?]

**Fonctionnalités principales :**

- [Fonctionnalité 1]
- [Fonctionnalité 2]
- [Fonctionnalité 3]

## Captures d'écran

| [Écran 1] | [Écran 2] | [Écran 3] |
|-----------|-----------|-----------|
| ![[Écran 1]](docs/captures/[fichier].png) | ![[Écran 2]](docs/captures/[fichier].png) | ![[Écran 3]](docs/captures/[fichier].png) |

## Écrans

| Écran | Rôle | Fichier |
|-------|------|---------|
| [Accueil] | [Ce que l'utilisateur y fait] | `lib/screens/[fichier].dart` |
| [Liste] | [...] | `lib/screens/[fichier].dart` |
| [Détail] | [...] | `lib/screens/[fichier].dart` |
| [...] | [...] | `lib/screens/[fichier].dart` |

## API utilisée

- **Nom :** [Nom de l'API]
- **Documentation :** [URL]
- **Clé nécessaire :** [Oui / Non. Si oui, expliquer comment la fournir sans la commiter.]

| Méthode | Endpoint | Utilisé dans |
|---------|----------|--------------|
| GET | `[/chemin?parametre=valeur]` | `lib/services/[fichier].dart` |
| GET | `[/chemin/{id}]` | `lib/services/[fichier].dart` |

## Architecture

```
lib/
├── main.dart
├── models/      [fichiers]
├── services/    [fichiers]
├── providers/   [fichiers]
├── screens/     [fichiers]
└── widgets/     [fichiers]
```

**État global :** [Quel(s) ChangeNotifier, quelles données ils contiennent, quels écrans les lisent ou les modifient.]

## Respect des exigences

| N° | Exigence | Où dans le code | Remarque |
|----|----------|-----------------|----------|
| E1 | 4 à 5 écrans minimum | [fichiers] | [nombre d'écrans] |
| E2 | Liste issue d'un webservice | [fichier et widget] | [gestion du chargement et des erreurs] |
| E3 | Écran de détail pour chaque élément | [fichier] | [ce qui est passé à l'écran] |
| E4 | État global avec Provider | [fichier] | [données partagées] |
| E5 | Layouts | [écrans les plus travaillés] | [adaptation aux tailles d'écran] |
| E6 | Stateful widget qui modifie le rendu | [fichier et widget] | [ce qui change à l'écran] |
| E7 | Navigation | [fichiers] | [données transmises] |

## Installation et lancement

Prérequis : Flutter stable 3.47 ou plus récent.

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
