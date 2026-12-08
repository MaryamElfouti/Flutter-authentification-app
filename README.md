# **Application Flutter : Authentification**

## **Description du projet**

Ce projet est une application développée avec **Flutter**. Elle met en place un système d'authentification simple : l'utilisateur accède à une page d'accueil, ouvre le menu latéral (Drawer), puis se connecte via un formulaire.

Après la connexion, l'application accueille l'utilisateur avec son nom et affiche ses informations dans le menu.

## **Fonctionnalités principales**

- Page d'accueil accessible dès le lancement de l'application.
- Menu latéral (Drawer) contenant l'option **Login** avant la connexion.
- Formulaire de connexion avec trois champs : nom, email et mot de passe.
- Validation des champs : des messages d'erreur s'affichent si un champ est vide ou incorrect.
- Après une connexion réussie, la page d'accueil affiche un message **Bonjour** suivi du nom de l'utilisateur.
- Dans le menu après connexion, l'application affiche la première lettre du nom, ainsi que le nom et l'email de l'utilisateur.
- Option **Logout** pour se déconnecter et revenir à l'état initial.

## **Technologies utilisées**

- Flutter
- Dart
- Material Design

## **Captures d'écran**

### 1. Page d'accueil

![Page d'accueil](./ScreenShots/pageAccueil.PNG)

### 2. Menu avant connexion

![Menu avant connexion](./ScreenShots/MenuAvantConnexion.PNG)

### 3. Cas d'erreur

![Cas d'erreur](./ScreenShots/CasErreur.PNG)

### 4. Connexion

![Connexion](./ScreenShots/Connexion.PNG)

### 5. Accueil et menu après connexion

![Accueil et menu après connexion](./ScreenShots/AccueilEtMenuApresConnexion.PNG)

## **Installation et lancement du projet**

1. Cloner le projet :

```bash
git clone https://github.com/MaryamElfouti/Flutter-authentification-app.git
```

2. Accéder au dossier du projet :

```bash
cd Flutter-authentification-app
```

3. Installer les dépendances :

```bash
flutter pub get
```

4. Lancer l'application :

```bash
flutter run
```

## **Conclusion**

Ce projet m'a permis de pratiquer Flutter, de créer des formulaires avec validation, de gérer la navigation avec un Drawer et d'afficher des informations selon l'état de connexion de l'utilisateur.