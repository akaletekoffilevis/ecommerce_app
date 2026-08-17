import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/catalogue_provider.dart';
import '../providers/filtre_provider.dart';
import '../widgets/etat_chargement.dart';
import '../widgets/etat_erreur.dart';
import '../widgets/etat_vide.dart';
import '../widgets/produit_card.dart';

/// Écran principal : catalogue des produits avec recherche,
/// filtre par catégorie et tri.
///
/// Utilise `AsyncValue` pour gérer les états de chargement et d'erreur
/// du provider `catalogueProvider` (FutureProvider).
class CatalogueScreen extends ConsumerWidget {
  const CatalogueScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogue = ref.watch(catalogueProvider);
    final produitsFiltres = ref.watch(produitsFiltresProvider);
    final filtre = ref.watch(filtreProvider);
    final categories = ref.watch(categoriesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Boutique')),
      body: catalogue.when(
        // État de chargement : le JSON se charge (délai simulé).
        loading: () => const EtatChargement(),
        // État d'erreur : on propose de recharger.
        error: (erreur, _) => EtatErreur(
          message: 'Impossible de charger les produits :\n$erreur',
          onReessayer: () => ref.invalidate(catalogueProvider),
        ),
        // État de succès : affichage du catalogue.
        data: (_) => Column(
          children: [
            _zoneFiltres(filtre, categories, ref),
            Expanded(
              child: produitsFiltres.isEmpty
                  ? const EtatVide(
                      icone: Icons.search_off,
                      titre: 'Aucun produit trouvé',
                      sousTitre: 'Essayez un autre mot-clé ou une autre catégorie.',
                    )
                  : _listeProduits(produitsFiltres, ref),
            ),
          ],
        ),
      ),
    );
  }

  /// Zone avec la recherche, la catégorie et le tri.
  Widget _zoneFiltres(
    FiltreEtat filtre,
    List<String> categories,
    WidgetRef ref,
  ) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          // Recherche par texte.
          TextField(
            onChanged: (valeur) =>
                ref.read(filtreProvider.notifier).changerRecherche(valeur),
            decoration: InputDecoration(
              hintText: 'Rechercher un produit...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
            ),
          ),
          const SizedBox(height: 12),
          // Filtre par catégorie + tri.
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: filtre.categorie,
                  decoration: const InputDecoration(
                    labelText: 'Catégorie',
                    prefixIcon: Icon(Icons.category),
                    isDense: true,
                  ),
                  items: [
                    for (final categorie in categories)
                      DropdownMenuItem(
                        value: categorie,
                        child: Text(categorie),
                      ),
                  ],
                  onChanged: (valeur) => ref
                      .read(filtreProvider.notifier)
                      .changerCategorie(valeur!),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: filtre.tri,
                  decoration: const InputDecoration(
                    labelText: 'Tri',
                    prefixIcon: Icon(Icons.sort),
                    isDense: true,
                  ),
                  items: const [
                    DropdownMenuItem(value: 'nom', child: Text('Nom (A-Z)')),
                    DropdownMenuItem(value: 'prix_asc', child: Text('Prix croissant')),
                    DropdownMenuItem(value: 'prix_desc', child: Text('Prix décroissant')),
                  ],
                  onChanged: (valeur) => ref
                      .read(filtreProvider.notifier)
                      .changerTri(valeur!),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Liste des produits : grille sur tablette, liste verticale sur mobile.
  Widget _listeProduits(List produits, WidgetRef ref) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final estTablette = constraints.maxWidth > 600;
        if (estTablette) {
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 240,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.72,
            ),
            itemCount: produits.length,
            itemBuilder: (context, index) {
              final produit = produits[index];
              return ProduitCard(
                produit: produit,
                onTap: () => Navigator.pushNamed(
                  context,
                  '/detail',
                  arguments: produit,
                ),
              );
            },
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: produits.length,
          itemBuilder: (context, index) {
            final produit = produits[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ProduitCard(
                produit: produit,
                onTap: () => Navigator.pushNamed(
                  context,
                  '/detail',
                  arguments: produit,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
