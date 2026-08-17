import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/produit.dart';

/// Service qui charge la liste des produits.
///
/// C'est la couche "données" : elle lit le fichier JSON local
/// et simule un petit délai réseau pour tester les états de
/// chargement dans l'interface.
class CatalogueService {
  Future<List<Produit>> chargerProduits() async {
    // Simule un appel réseau (latence artificielle).
    await Future.delayed(const Duration(milliseconds: 800));

    // Lit le fichier JSON déclaré dans les assets.
    final donnees = await rootBundle.loadString('assets/data/produits.json');
    final liste = jsonDecode(donnees) as List<dynamic>;

    // Transforme chaque entrée JSON en objet Produit.
    return liste
        .map((item) => Produit.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
