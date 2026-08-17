import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ecommerce_app/main.dart';

void main() {
  testWidgets('La boutique charge et affiche le catalogue', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: EcommerceApp()));

    // La barre de navigation doit être visible.
    expect(find.byType(NavigationBar), findsOneWidget);

    // On laisse le FutureProvider (chargement du JSON) se terminer.
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Des produits du catalogue doivent s'afficher.
    expect(find.text('Boutique'), findsAtLeastNWidgets(1));
    expect(find.textContaining('€'), findsWidgets);
  });
}
