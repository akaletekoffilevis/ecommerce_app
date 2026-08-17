import 'package:ecommerce_app/models/produit.dart';
import 'package:ecommerce_app/providers/catalogue_provider.dart';
import 'package:ecommerce_app/providers/favoris_provider.dart';
import 'package:ecommerce_app/providers/filtre_provider.dart';
import 'package:ecommerce_app/providers/panier_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

Produit produit(int id, {double prix = 10, String categorie = 'Accessoires'}) =>
    Produit(
      id: 'p$id',
      nom: 'Produit $id',
      categorie: categorie,
      prix: prix,
      emoji: '🎁',
      couleur: 0xFFE3F2FD,
      description: 'Description $id',
    );

/// Container avec un catalogue de test (sans passer par les assets).
ProviderContainer containerAvecCatalogue() {
  return ProviderContainer(
    overrides: [
      catalogueProvider.overrideWith(
        (ref) async => [
          produit(1),
          produit(2, categorie: 'Electronique'),
        ],
      ),
    ],
  );
}

void main() {
  group('PanierNotifier', () {
    test('ajouter deux fois le même produit cumule la quantité', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(panierProvider.notifier);
      notifier.ajouter(produit(1));
      notifier.ajouter(produit(1));
      notifier.ajouter(produit(2));

      final panier = container.read(panierProvider);
      expect(panier.length, 2);
      expect(panier.first.quantite, 2);
    });

    test('diminuer retire l\'article quand la quantité atteint zéro', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(panierProvider.notifier);
      notifier.ajouter(produit(1));
      notifier.diminuer(produit(1));

      expect(container.read(panierProvider), isEmpty);
    });

    test('le total est la somme des prix * quantités', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(panierProvider.notifier);
      notifier.ajouter(produit(1, prix: 5));
      notifier.ajouter(produit(1, prix: 5));
      notifier.ajouter(produit(2, prix: 10));

      expect(container.read(panierTotalProvider), 20);
    });
  });

  group('FavorisNotifier', () {
    setUp(() {
      // Base de données in-memory pour SharedPreferences.
      SharedPreferences.setMockInitialValues({});
    });

    test('basculer ajoute puis retire un favori', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      // Laisse le temps à l'initialisation asynchrone de se terminer.
      await Future<void>.delayed(Duration.zero);

      final notifier = container.read(favorisProvider.notifier);
      await notifier.basculer('p3');
      expect(container.read(favorisProvider), ['p3']);

      await notifier.basculer('p3');
      expect(container.read(favorisProvider), isEmpty);
    });
  });

  group('FiltreNotifier', () {
    test('le filtre vide renvoie le catalogue complet', () async {
      final container = containerAvecCatalogue();
      addTearDown(container.dispose);

      await container.read(catalogueProvider.future);

      expect(container.read(filtreProvider).recherche, '');
      expect(container.read(produitsFiltresProvider).length, 2);
    });

    test('le filtre sélectionne uniquement la catégorie voulue', () async {
      final container = containerAvecCatalogue();
      addTearDown(container.dispose);

      await container.read(catalogueProvider.future);

      container
          .read(filtreProvider.notifier)
          .changerCategorie('Electronique');

      final liste = container.read(produitsFiltresProvider);
      expect(liste.map((p) => p.id), ['p2']);
    });

    test('la recherche correspond sur le nom du produit', () async {
      final container = containerAvecCatalogue();
      addTearDown(container.dispose);

      await container.read(catalogueProvider.future);

      container
          .read(filtreProvider.notifier)
          .changerRecherche('produit 2');

      final liste = container.read(produitsFiltresProvider);
      expect(liste.map((p) => p.id), ['p2']);
    });
  });
}
