# Smart Student Assistant

Application mobile Flutter développée dans le cadre d'un module de formation.

## Description

Smart Student Assistant est une application mobile qui vise à assister les étudiants dans leur environnement académique en proposant :
- Une interface claire et cohérente
- Une navigation simple via un menu latéral
- Des pages informatives
- Un chatbot connecté à une API REST
- Un thème global professionnel

## Structure du projet

```
lib/
├── main.dart
├── theme/
│   └── app_theme.dart
├── pages/
│   ├── home_page.dart
│   ├── profile_page.dart
│   ├── settings_page.dart
│   ├── about_page.dart
│   └── chatbot_page.dart
├── widgets/
├── services/
│   ├── api_service.dart
│   └── chat_service.dart
└── models/
    └── chat_message.dart
```

## Installation

1. Assurez-vous d'avoir Flutter installé sur votre machine
2. Clonez ou téléchargez ce projet
3. Installez les dépendances :
```bash
flutter pub get
```

4. Générez les fichiers nécessaires pour Retrofit :
```bash
flutter pub run build_runner build
```

5. Lancez l'application :
```bash
flutter create .
flutter run
```

## Fonctionnalités

- **Page Accueil** : Message de bienvenue et aperçu des fonctionnalités
- **Menu latéral** : Navigation avec avatar et informations utilisateur
- **Page Profil** : Affichage des informations de l'étudiant
- **Page Paramètres** : Options de configuration (statique)
- **Page À propos** : Description de l'application et contexte pédagogique
- **Page Chatbot** : Interface de chat avec intégration API REST via Retrofit

## Technologies utilisées

- Flutter & Dart
- Retrofit & Dio pour les appels API
- Material Design 3
- Architecture modulaire

## Contraintes respectées

- ✅ Utilisation de Retrofit avec Dio pour les appels API
- ✅ Aucun state management externe (Provider, Bloc, Riverpod, GetX interdits)
- ✅ Gestion de l'état avec setState, FutureBuilder, TextEditingController
- ✅ Respect du thème global pour le style
- ✅ Aucune couleur codée directement dans les widgets

## Notes

Le chatbot utilise une API simulée par défaut. Pour utiliser une vraie API, modifiez l'URL de base dans `lib/services/chat_service.dart`.

