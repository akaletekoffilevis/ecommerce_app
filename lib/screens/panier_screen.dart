import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/panier_provider.dart';
import '../widgets/etat_vide.dart';

/// Écran du panier : liste des articles, changement de quantité,
/// suppression et prix total.
class PanierScreen extends ConsumerWidget {
  const PanierScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final articles = ref.watch(panierProvider);
    final total = ref.watch(panierTotalProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Panier')),
      body: articles.isEmpty
          ? const EtatVide(
              icone: Icons.shopping_cart_outlined,
              titre: 'Votre panier est vide',
              sousTitre: 'Ajoutez des produits depuis le catalogue.',
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: articles.length,
                    itemBuilder: (context, index) {
                      final article = articles[index];
                      return _ligneArticle(context, article, ref);
                    },
                  ),
                ),
                // Récapitulatif + bouton commander.
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Total : ${total.toStringAsFixed(2)} €',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                      FilledButton.icon(
                        onPressed: () => ScaffoldMessenger.of(context)
                            .showSnackBar(const SnackBar(
                          content: Text('Commande envoyée (démo)'),
                        )),
                        icon: const Icon(Icons.check),
                        label: const Text('Commander'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  /// Une ligne du panier : produit, quantité, prix, suppression.
  Widget _ligneArticle(
      BuildContext context, ItemPanier article, WidgetRef ref) {
    final notifier = ref.read(panierProvider.notifier);
    final produit = article.produit;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Visuel du produit.
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: Color(produit.couleur),
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Text(produit.emoji, style: const TextStyle(fontSize: 28)),
            ),
            const SizedBox(width: 12),
            // Nom + prix unitaire.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    produit.nom,
                    style: Theme.of(context).textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${produit.prix.toStringAsFixed(2)} €',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            // Contrôle de quantité (- nombre +).
            IconButton(
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: () => notifier.diminuer(produit),
            ),
            Text('${article.quantite}',
                style: Theme.of(context).textTheme.titleMedium),
            IconButton(
              icon: const Icon(Icons.add_circle_outline),
              onPressed: () => notifier.ajouter(produit),
            ),
            // Suppression de la ligne.
            IconButton(
              icon: const Icon(Icons.delete_outline),
              color: Theme.of(context).colorScheme.error,
              onPressed: () => notifier.retirer(produit),
            ),
          ],
        ),
      ),
    );
  }
}
