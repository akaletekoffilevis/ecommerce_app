import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/produit.dart';
import '../providers/favoris_provider.dart';

/// Carte réutilisable qui affiche un produit.
///
/// Utilisée dans le catalogue (liste ou grille) et dans les favoris.
/// Lit les favoris via Riverpod pour afficher le cœur correctement.
class ProduitCard extends ConsumerWidget {
  final Produit produit;
  final VoidCallback onTap;

  const ProduitCard({super.key, required this.produit, required this.onTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final favoris = ref.watch(favorisProvider);
    final estFavori = favoris.contains(produit.id);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Zone colorée avec l'emoji du produit.
            AspectRatio(
              aspectRatio: 16 / 10,
              child: Container(
                color: Color(produit.couleur),
                alignment: Alignment.center,
                child: Text(produit.emoji, style: const TextStyle(fontSize: 48)),
              ),
            ),
            // Informations : nom, catégorie, prix, favori.
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          produit.nom,
                          style: theme.textTheme.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      // Bouton favori (cœur plein ou vide).
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        icon: Icon(
                          estFavori ? Icons.favorite : Icons.favorite_border,
                          size: 20,
                          color: estFavori ? Colors.red : null,
                        ),
                        onPressed: () => ref
                            .read(favorisProvider.notifier)
                            .basculer(produit.id),
                      ),
                    ],
                  ),
                  Text(
                    produit.categorie,
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${produit.prix.toStringAsFixed(2)} €',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
