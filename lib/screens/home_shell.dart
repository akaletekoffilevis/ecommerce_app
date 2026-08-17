import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/panier_provider.dart';
import 'catalogue_screen.dart';
import 'favoris_screen.dart';
import 'panier_screen.dart';
import 'profil_screen.dart';

/// Coquille principale : barre de navigation en bas avec 4 onglets.
///
/// `IndexedStack` garde l'état de chaque onglet en mémoire.
class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  int _index = 0;

  static const _ecrans = [
    CatalogueScreen(),
    FavorisScreen(),
    PanierScreen(),
    ProfilScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final comptePanier = ref.watch(panierCompteProvider);

    return Scaffold(
      body: IndexedStack(index: _index, children: _ecrans),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) => setState(() => _index = index),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Boutique',
          ),
          const NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favoris',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: comptePanier > 0,
              label: Text('$comptePanier'),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: comptePanier > 0,
              label: Text('$comptePanier'),
              child: const Icon(Icons.shopping_cart),
            ),
            label: 'Panier',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
