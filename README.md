# Covoiturage App - PFE 2023

Une application mobile de **covoiturage** développée avec **Flutter**, **Dart** et **Firebase** dans le cadre du projet de fin d'études 2023.  
L'application permet aux utilisateurs de partager des trajets, réserver des places et communiquer facilement entre conducteurs et passagers.

---

## 🗂 Arborescence du projet

```text
.dart_tool/        # Fichiers générés par les outils Dart.
.idea/             # Fichiers de configuration spécifiques à IntelliJ/Android Studio.
.vscode/           # Fichiers de configuration spécifiques à Visual Studio Code.
android/           # Code spécifique à la plateforme Android.
assets/            # Ressources de l'application (images, polices, etc.).
build/             # Fichiers et artefacts générés lors de la construction.
ios/               # Code spécifique à la plateforme iOS.
lib/               # Code source Dart de l'application.
├─ auth/           # Dossier d'authentification
│  ├─ auth.dart
│  ├─ DAuth.dart
│  └─ DriverPage.dart
├─ firebase_options.dart
├─ FirstPage.dart
├─ ForgotPage.dart
├─ Home.dart
├─ HomePage.dart
├─ Login_Page.dart
├─ main.dart       # Point d'entrée de l'application
├─ navbar.dart
├─ Profile.dart
├─ RegisterPage.dart
└─ Search.dart
linux/
macos/
windows/
⚙️ Fonctionnalités principales
Authentification : Inscription, connexion et récupération de mot de passe.

Profil utilisateur : Gestion du profil et informations personnelles.

Recherche de trajets : Trouver des trajets disponibles selon la destination et la date.

Proposer un trajet : Les conducteurs peuvent proposer des trajets avec détails.

Navigation : Barre de navigation entre les différentes pages de l'application.

Firebase : Utilisé pour l’authentification, la base de données et le stockage des données.

🛠 Technologies utilisées
Flutter & Dart : Framework et langage pour le développement mobile multiplateforme.

Firebase : Authentification, Firestore pour la base de données et stockage.

Android / iOS : Support des plateformes mobiles principales.

🚀 Installation
Cloner le projet

bash
Copier le code
git clone https://github.com/GouaaballaSalma/CovoiturageMobile.git
Se déplacer dans le dossier du projet

bash
Copier le code
cd covoiturage-app
Installer les dépendances

bash
Copier le code
flutter pub get
Lancer l'application

bash
Copier le code
flutter run

📌 Structure des pages principales
Page / Fichier	Description
main.dart	Point d'entrée de l'application.
FirstPage.dart	Page d'accueil avec choix de connexion ou inscription.
Login_Page.dart	Page de connexion.
RegisterPage.dart	Page d'inscription.
ForgotPage.dart	Page pour réinitialiser le mot de passe.
Home.dart	Page principale après connexion.
HomePage.dart	Tableau de bord ou liste des trajets.
Profile.dart	Profil utilisateur et paramètres.
Search.dart	Recherche de trajets.
DriverPage.dart	Interface spécifique pour les conducteurs.
DAuth.dart	Gestion de l’authentification via Firebase.
navbar.dart	Barre de navigation entre les pages.
firebase_options.dart	Configuration Firebase pour l’application.

📂 Assets
Images, icônes et polices stockées dans le dossier assets/.

À ajouter dans pubspec.yaml pour utilisation dans l'application.

✨ Contribution
Ce projet est réalisé dans le cadre du PFE 2023.
Les contributions sont possibles via des pull requests pour améliorer l'application ou ajouter de nouvelles fonctionnalités.

