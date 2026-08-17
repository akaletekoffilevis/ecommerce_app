import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/catalogue_provider.dart';
import '../providers/favoris_provider.dart';
import '../widgets/etat_chargement.dart';
import '../widgets/etat_erreur.dart';
import '../widgets/etat_vide.dart';
import '../widgets/produit_card.dart';

/// Écran des favoris : liste des produits mis en favori.
///
/// La liste des favoris étant persistée, elle est conservée
/// même après le redémarrage de l'application.
class FavorisScreen extends ConsumerWidget {
  const FavorisScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogue = ref.watch(catalogueProvider);
    final favoris = ref.watch(favorisProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Favoris')),
      body: catalogue.when(
        loading: () => const EtatChargement(),
        error: (erreur, _) => EtatErreur(
          message: 'Impossible de charger les produits :\n$erreur',
          onReessayer: () => ref.invalidate(catalogueProvider),
        ),
        data: (produits) {
          // Garde uniquement les produits qui sont en favori.
          final produitsFavoris =
              produits.where((p) => favoris.contains(p.id)).toList();

          if (produitsFavoris.isEmpty) {
            return const EtatVide(
              icone: Icons.favorite_border,
              titre: 'Aucun favori',
              sousTitre:
                  'Touchez le cœur d\'un produit pour le retrouver ici.',
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: produitsFavoris.length,
            itemBuilder: (context, index) {
              final produit = produitsFavoris[index];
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
      ),
    );
  }
}
