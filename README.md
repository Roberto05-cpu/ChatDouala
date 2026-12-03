# ChatDouala

ChatDouala est une interface de messagerie mobile inspirée de WhatsApp, développée avec **Flutter**. Le projet présente une expérience complète avec les conversations, les mises à jour, les communautés, le profil utilisateur et le changement de thème clair/sombre.

> Projet frontend démonstratif : les données sont actuellement simulées localement et aucune connexion à un serveur de messagerie ou à une base de données n'est encore configurée.

## Fonctionnalités

- Liste des conversations avec recherche par nom
- Compteur des messages non lus
- Envoi de messages dans une conversation
- Recherche de texte dans les messages
- Navigation entre les conversations, les actus, les communautés et le profil
- Consultation des statuts des contacts
- Création visuelle de communautés
- Modification du nom et du statut du profil
- Sélection du thème clair ou sombre
- Compatible Android, iOS, Web et Windows

## Captures d'écran

### Liste des conversations

![Écran principal de ChatDouala](home.jpeg)

## Technologies utilisées

- Flutter
- Dart
- Material Design
- Données locales simulées
- `ValueNotifier` pour le thème

## Structure du projet

```text
lib/
├── data/
│   └── fake_data.dart
├── models/
│   ├── contact.dart
│   ├── message.dart
│   └── my_profile.dart
├── pages/
│   ├── appearance_screen.dart
│   ├── chat_screen.dart
│   ├── communities_screen.dart
│   ├── conversations_screen.dart
│   ├── edit_profile_screen.dart
│   ├── home_screen.dart
│   ├── profile_screen.dart
│   └── update_screen.dart
├── widgets/
│   ├── conversation_tile.dart
│   ├── message_bubble.dart
│   ├── searchbar.dart
│   └── settingProfile.dart
└── main.dart
assets/
└── images/
```

## Prérequis

- [Flutter SDK](https://docs.flutter.dev/get-started/install) compatible avec Dart 3.13.5
- Dart 3.13.5 ou supérieur
- Un émulateur ou un appareil physique
- Android Studio / VS Code avec les extensions Flutter et Dart

## Installation

1. Cloner le dépôt :

```bash
git clone https://github.com/Roberto05-cpu/ChatDouala.git
cd ChatDouala
```

2. Installer les dépendances :

```bash
flutter pub get
```

3. Vérifier la configuration Flutter :

```bash
flutter doctor
```

4. Lancer l'application :

```bash
flutter run
```

## Commandes utiles

```bash
# Analyser le code
flutter analyze

# Exécuter les tests
flutter test

# Générer l'application Android
flutter build apk

# Générer l'application Windows
flutter build windows
```

## Évolutions possibles

- Ajouter Firebase Authentication
- Connecter une base de données Cloud Firestore
- Envoyer des messages en temps réel
- Ajouter les appels audio et vidéo
- Activer l'envoi d'images, de documents et de fichiers audio
- Ajouter les notifications push
- Persister les données et les préférences utilisateur
- Sécuriser les conversations avec le chiffrement de bout en bout

## Auteur

Projet réalisé par **Roberto05-cpu**.
