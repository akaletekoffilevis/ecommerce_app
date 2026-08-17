import 'package:flutter/material.dart';

/// Indicateur de chargement réutilisable.
///
/// Affiché pendant que le catalogue se charge (état `AsyncValue.loading`).
class EtatChargement extends StatelessWidget {
  const EtatChargement({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Chargement du catalogue...'),
        ],
      ),
    );
  }
}
