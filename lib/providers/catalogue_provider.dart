import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/produit.dart';
import '../services/catalogue_service.dart';
import 'filtre_provider.dart';

/// Charge le catalogue de façon asynchrone (FutureProvider).
///
/// L'interface utilise `AsyncValue` pour gérer les trois états :
/// - chargement (loading)
/// - données (data)
/// - erreur (error)
final catalogueProvider = FutureProvider<List<Produit>>((ref) {
  return CatalogueService().chargerProduits();
});

/// Liste des catégories disponibles (pour le filtre).
final categoriesProvider = Provider<List<String>>((ref) {
  final produits = ref.watch(catalogueProvider).valueOrNull ?? [];
  final categories = produits.map((p) => p.categorie).toSet().toList()..sort();
  return ['Toutes', ...categories];
});

/// Produits filtrés et triés selon le filtre courant (Provider dérivé).
final produitsFiltresProvider = Provider<List<Produit>>((ref) {
  final produits = ref.watch(catalogueProvider).valueOrNull ?? [];
  final filtre = ref.watch(filtreProvider);

  // 1. Filtre par texte de recherche et par catégorie.
  final resultat = produits.where((produit) {
    final texte = filtre.recherche.toLowerCase();
    final correspondTexte =
        texte.isEmpty || produit.nom.toLowerCase().contains(texte);
    final correspondCategorie = filtre.categorie == 'Toutes' ||
        produit.categorie == filtre.categorie;
    return correspondTexte && correspondCategorie;
  }).toList();

  // 2. Tri selon le choix de l'utilisateur.
  switch (filtre.tri) {
    case 'prix_asc':
      resultat.sort((a, b) => a.prix.compareTo(b.prix));
    case 'prix_desc':
      resultat.sort((a, b) => b.prix.compareTo(a.prix));
    default:
      resultat.sort(
          (a, b) => a.nom.toLowerCase().compareTo(b.nom.toLowerCase()));
  }
  return resultat;
});
