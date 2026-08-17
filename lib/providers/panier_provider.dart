import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/produit.dart';

/// Une ligne du panier : le produit choisi et sa quantité.
class ItemPanier {
  final Produit produit;
  final int quantite;

  const ItemPanier({required this.produit, required this.quantite});
}

/// Notifier du panier : ajout, suppression et changement de quantité.
class PanierNotifier extends StateNotifier<List<ItemPanier>> {
  PanierNotifier() : super(const []);

  /// Ajoute un produit (augmente la quantité s'il est déjà présent).
  void ajouter(Produit produit) {
    final index = state.indexWhere((item) => item.produit.id == produit.id);
    if (index == -1) {
      state = [...state, ItemPanier(produit: produit, quantite: 1)];
    } else {
      final item = state[index];
      final nouvelleListe = [...state];
      nouvelleListe[index] = ItemPanier(
        produit: item.produit,
        quantite: item.quantite + 1,
      );
      state = nouvelleListe;
    }
  }

  /// Diminue la quantité (retire le produit si elle tombe à 0).
  void diminuer(Produit produit) {
    final index = state.indexWhere((item) => item.produit.id == produit.id);
    if (index == -1) return;

    final item = state[index];
    if (item.quantite <= 1) {
      retirer(produit);
      return;
    }
    final nouvelleListe = [...state];
    nouvelleListe[index] = ItemPanier(
      produit: item.produit,
      quantite: item.quantite - 1,
    );
    state = nouvelleListe;
  }

  /// Retire complètement le produit du panier.
  void retirer(Produit produit) {
    state = state.where((item) => item.produit.id != produit.id).toList();
  }
}

/// Provider du panier (StateNotifierProvider).
final panierProvider =
    StateNotifierProvider<PanierNotifier, List<ItemPanier>>(
  (ref) => PanierNotifier(),
);

/// Nombre total d'articles (pour le badge de la barre de navigation).
final panierCompteProvider = Provider<int>((ref) {
  return ref
      .watch(panierProvider)
      .fold(0, (total, item) => total + item.quantite);
});

/// Prix total du panier (Provider dérivé).
final panierTotalProvider = Provider<double>((ref) {
  return ref
      .watch(panierProvider)
      .fold(0.0, (total, item) => total + item.produit.prix * item.quantite);
});
