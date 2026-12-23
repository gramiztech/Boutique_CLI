# Boutique CLI (`boutique_cli`)

Application en ligne de commande (CLI) développée en **Dart** permettant de gérer l'inventaire et les ventes d'une petite boutique directement depuis le terminal.

## Fonctionnalités

* **Afficher le stock** : liste tous les produits avec leur nom, prix unitaire (en FCFA) et quantité disponible.
* **Ajouter un produit** : ajoute un nouvel article à l'inventaire ou augmente la quantité d'un produit déjà existant .
* **Vendre un produit** : vérifie le stock disponible, déduit la quantité vendue et affiche le montant total de la facture.
* **Valeur totale du stock** : calcule la valeur globale de l'inventaire (`prix × quantité`).
* **Quitter** : ferme proprement le programme.



## Structure des données

L'inventaire est stocké en mémoire sous forme de liste de dictionnaires 

## Notions utilisées

* **Entrées / sorties console (`dart:io`)** 
* **Structures de données** : `List>` pour mettre les produits temporellement  en mémoire.
* **Structures de contrôle** 
* **Null safety** : types nullables 
* **Fonctions** : (`afficherStock`, `ajouterProduit`, `vendreProduit`, `calculerValeurStock`).
* **Formatage et manipulation de chaînes** : `.trim()`, `.toLowerCase()`, `.toStringAsFixed()` 

## Nouvelles notions apprises

* **`stdin.readLineSync()`** : Permet de lire des saisies utilisateur de manière sécurisée.
* **`int.tryParse()` et `double.tryParse()`** : Convertir du texte en nombre sans exception.
* **`nom.trim()`** : Nettoyer les entrées utilisateur

## Défis rencontrés

* **Comment éviter les doublons dans l inventaire** : détecter si un produit existe déjà dans l'inventaire .
* **La gestion du stock lors des ventes** : vérifier que la quantité disponible est suffisante avant de valider une vente et de calculer la facture.

## Prochaines améliorations prévues  (V2)

* Sauvegarder et charger l'inventaire depuis un fichier **JSON** pour conserver les données après fermeture.
* Ajouter une option pour **supprimer un produit** ou **modifier son prix**.
* Enregistrer un historique des ventes.

## Prérequis

* [Dart SDK](https://dart.dev/get-dart) installé sur votre machine.

## Installation et exécution

1. Clonez ou téléchargez ce projet.
2. Placez-vous dans le dossier du projet.
3. Lancez l'application :

```bash
dart run boutique.dart
```
*(Remplacez `boutique.dart` par le nom réel de votre fichier source, par exemple `bin/boutique_cli.dart`.)*