import 'dart:io';

// base de données
List<Map<String, dynamic>> inventaire = [
  {}
];
 

void main() {
  bool continuer = true;

  print('--- Bienvenue sur Boutique ---');

  while (continuer) {
    print('\nMenu principal :');
    print('1. Afficher le stock');
    print('2. Ajouter un produit');
    print('3. Vendre un produit');
    print('4. Voir la valeur totale du stock');
    print('5. Quitter');
    stdout.write('Votre choix (1-5) : ');

    String? saisie = stdin.readLineSync();
    int? choix = int.tryParse(saisie ?? '');

    switch (choix) {
      case 1:
        afficherStock();
        break;
      case 2:
        ajouterProduit();
        break;
      case 3:
        vendreProduit();
        break;
      case 4:
        double total = calculerValeurStock();
        print('La valeur totale du stock est de : ${total.toStringAsFixed(2)} fcfa');
        break;
      case 5:
        continuer = false;
        print('Au revoir et à bientôt !');
        break;
      default:
        print('Choix invalide, veuillez entrer un nombre entre 1 et 5.');
    }
  }
}

/// 1. Affichage de tout les produits du stock
void afficherStock() {
  if (inventaire.isEmpty) {
    print('Le stock est actuellement vide.');
    return;
  }

  print('\n--- État du Stock ---');
  for (var produit in inventaire) {
    print('Produit : ${produit['nom']} | Prix : ${produit['prix']} fcfa | Quantité en stock : ${produit['quantite']}');
  }
}

/// 2. Ajouter un produit ou mettre à jour sa quantité s'il existe déjà
void ajouterProduit() {
  stdout.write('Nom du produit : ');
  String? nom = stdin.readLineSync();
  if (nom == null || nom.trim().isEmpty) {
    print('Le nom ne peut pas être vide.');
    return;
  }

  stdout.write('Prix du produit (fcfa) : ');
  String? prixInput = stdin.readLineSync();
  double? prix = double.tryParse(prixInput ?? '');
  if (prix == null || prix <= 0) {
    print('Prix invalide. Veuillez entrer un nombre positif.');
    return;
  }

  stdout.write('Quantité initiale : ');
  String? quantiteInput = stdin.readLineSync();
  int? quantite = int.tryParse(quantiteInput ?? '');
  if (quantite == null || quantite < 0) {
    print('Quantité invalide.');
    return;
  }

  // Mise à jour de la quantité du produit si il existait déjà dans l inventaire .
  bool produitExiste = false;
  for (var produit in inventaire) {
    if (produit['nom'].toString().toLowerCase() == nom.trim().toLowerCase()) {
      produit['quantite'] = (produit['quantite'] as int) + quantite;
      produitExiste = true;
      print('Produit existant mis à jour ! Nouvelle quantité : ${produit['quantite']}');
      break;
    }
  }

  if (!produitExiste) {
    inventaire.add({
      'nom': nom.trim(),
      'prix': prix,
      'quantite': quantite,
    });
    print('Nouveau produit ajouté avec succès !');
  }
}

/// Vente de produit
void vendreProduit() {
  stdout.write('Nom du produit à vendre : ');
  String? nom = stdin.readLineSync();
  if (nom == null || nom.trim().isEmpty) {
    print(' Nom invalide.');
    return;
  }

  stdout.write('Quantité demandée : ');
  String? quantiteInput = stdin.readLineSync();
  int? quantiteAchetee = int.tryParse(quantiteInput ?? '');
  if (quantiteAchetee == null || quantiteAchetee <= 0) {
    print('Quantité demandée invalide.');
    return;
  }

  // Recherche du produit
  for (var produit in inventaire) {
    if (produit['nom'].toString().toLowerCase() == nom.trim().toLowerCase()) {
      int stockActuel = produit['quantite'] as int;

      // Vérification du stock 
      if (stockActuel >= quantiteAchetee) {
        produit['quantite'] = stockActuel - quantiteAchetee;
        double totalFacture = (produit['prix'] as double) * quantiteAchetee;
        print('Vente réussie !');
        print('Total à payer : ${totalFacture.toStringAsFixed(2)} fcfa');
        return;
      } else {
        print(' Stock insuffisant ! Il ne reste que $stockActuel unité(s) de "${produit['nom']}".');
        return;
      }
    }
  }

  print(' Désolé, le produit "$nom" n\'existe pas dans notre magasin.');
}

/// 4. Calcul de la valeur totale du stock
double calculerValeurStock() {
  double total = 0.0;
  for (var produit in inventaire) {
    double prix = produit['prix'] as double;
    int quantite = produit['quantite'] as int;
    total += prix * quantite;
  }
  return total;
}