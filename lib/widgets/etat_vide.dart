import 'package:flutter/material.dart';

/// État vide réutilisable.
///
/// Affiché quand le panier est vide, qu'aucun favori n'existe
/// ou qu'aucun produit ne correspond au filtre.
class EtatVide extends StatelessWidget {
  final IconData icone;
  final String titre;
  final String sousTitre;

  const EtatVide({
    super.key,
    required this.icone,
    required this.titre,
    required this.sousTitre,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icone, size: 64, color: theme.colorScheme.outline),
            const SizedBox(height: 12),
            Text(titre, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              sousTitre,
              style: theme.textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
