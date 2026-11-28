# Démarrer le projet

À faire **une seule fois par binôme**, dans l'ordre.

## 1. Vérifier son poste

```bash
flutter --version    # doit afficher Flutter 3.50.1, canal stable
flutter doctor       # corriger les points en rouge avant de continuer
```

Si votre version est plus ancienne : `flutter upgrade`. Le projet refuse de s'installer avec une version antérieure à 3.50.1.

Éditeur conseillé : VS Code avec l'extension **Flutter** (ou Android Studio avec le plugin Flutter).

## 2. Forker et partager le dépôt

1. **Un seul membre** clique sur **Fork** en haut de la page du dépôt.
2. Sur le fork : **Settings**, puis **Collaborators**, puis **Add people** : ajoutez votre binôme.
3. Le binôme accepte l'invitation reçue par e-mail.

## 3. Cloner le fork

```bash
git clone https://github.com/<votre-compte>/<nom-du-fork>.git
cd <nom-du-fork>
```

## 4. Renommer le projet

Choisissez un nom en minuscules, sans espace ni tiret (exemple : `ma_cave_a_vin`).

1. Dans `pubspec.yaml`, remplacez `name: projet_flutter` par votre nom.
2. Dans `test/widget_test.dart`, remplacez `package:projet_flutter/main.dart` par `package:<votre_nom>/main.dart`.

## 5. Générer les dossiers des plateformes

```bash
flutter create . --platforms=android,ios,web
```

Cette commande ajoute les dossiers `android/`, `ios/` et `web/` **sans modifier les fichiers déjà présents** (`lib/`, `pubspec.yaml`, `README.md`...).

## 6. Lancer l'application

```bash
flutter pub get
flutter run
```

Flutter vous demande sur quel appareil lancer l'application (émulateur Android, Chrome, téléphone branché...). Pour choisir directement : `flutter run -d chrome`.

## 7. Premier commit

```bash
git add .
git commit -m "Initialisation du projet"
git push
```

## 8. Activer la vérification automatique

Sur la page de votre fork : onglet **Actions**, puis cliquez sur le bouton qui active les workflows.
À chaque `push`, GitHub lance `flutter analyze` sur votre code. L'objectif est de rester au vert.

## En cas de problème

| Symptôme | Piste |
|----------|-------|
| `flutter create` refuse le nom du projet | Le `name` du `pubspec.yaml` contient une majuscule, un tiret ou un espace. |
| `Target of URI doesn't exist: package:material_ui/...` | Lancer `flutter pub get`, et vérifier que Flutter est en 3.50.1. |
| `The current Flutter SDK version is ...` au `pub get` | Flutter est trop ancien : `flutter upgrade`. |
| L'analyse échoue sur `test/widget_test.dart` | L'import du test ne correspond pas au nouveau nom du projet (étape 4). |
| Pas de réseau dans l'APK de release Android | Ajouter `<uses-permission android:name="android.permission.INTERNET"/>` dans `android/app/src/main/AndroidManifest.xml`. |
