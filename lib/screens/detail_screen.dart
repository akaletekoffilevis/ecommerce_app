import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/produit.dart';
import '../providers/favoris_provider.dart';
import '../providers/panier_provider.dart';

/// Écran de détail d'un produit.
///
/// Reçoit le produit en paramètre (passé via `arguments` de la route).
/// Permet d'ajouter au panier et de basculer en favori.
class DetailScreen extends ConsumerStatefulWidget {
  final Produit produit;

  const DetailScreen({super.key, required this.produit});

  @override
  ConsumerState<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends ConsumerState<DetailScreen> {
  /// Contrôle l'animation du bouton "Ajouter" (bonus).
  bool _agrandi = false;

  /// Ajoute le produit au panier avec une petite animation d'échelle.
  Future<void> _ajouterAuPanier() async {
    setState(() => _agrandi = true);
    await Future.delayed(const Duration(milliseconds: 150));
    if (!mounted) return;
    setState(() => _agrandi = false);

    ref.read(panierProvider.notifier).ajouter(widget.produit);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${widget.produit.nom} ajouté au panier'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final produit = widget.produit;
    final estFavori =
        ref.watch(favorisProvider).contains(produit.id);

    return Scaffold(
      appBar: AppBar(title: Text(produit.nom)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Visuel coloré avec l'emoji.
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                decoration: BoxDecoration(
                  color: Color(produit.couleur),
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: Text(produit.emoji, style: const TextStyle(fontSize: 72)),
              ),
            ),
            const SizedBox(height: 20),

            // Nom + bouton favori.
            Row(
              children: [
                Expanded(
                  child: Text(produit.nom, style: theme.textTheme.headlineSmall),
                ),
                IconButton(
                  tooltip: estFavori ? 'Retirer des favoris' : 'Ajouter aux favoris',
                  icon: Icon(
                    estFavori ? Icons.favorite : Icons.favorite_border,
                    color: estFavori ? Colors.red : null,
                    size: 28,
                  ),
                  onPressed: () => ref
                      .read(favorisProvider.notifier)
                      .basculer(produit.id),
                ),
              ],
            ),
            Text(produit.categorie, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 12),

            // Prix.
            Text(
              '${produit.prix.toStringAsFixed(2)} €',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Description.
            Text(produit.description, style: theme.textTheme.bodyLarge),
            const SizedBox(height: 24),

            // Bouton d'ajout au panier avec animation d'échelle (bonus).
            AnimatedScale(
              scale: _agrandi ? 1.08 : 1.0,
              duration: const Duration(milliseconds: 150),
              child: FilledButton.icon(
                onPressed: _ajouterAuPanier,
                icon: const Icon(Icons.add_shopping_cart),
                label: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text('Ajouter au panier'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
