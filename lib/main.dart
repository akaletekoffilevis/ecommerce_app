import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'models/produit.dart';
import 'screens/detail_screen.dart';
import 'screens/home_shell.dart';

/// Point d'entrée de l'application.
void main() {
  // ProviderScope : rend tous les providers Riverpod disponibles partout.
  runApp(const ProviderScope(child: EcommerceApp()));
}

/// Widget racine : thème et routes nommées.
class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ma Boutique',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      // Route initiale : la coquille avec la barre de navigation.
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeShell(),
        // Le produit est passé en paramètre de la route.
        '/detail': (context) => DetailScreen(
              produit: ModalRoute.of(context)!.settings.arguments as Produit,
            ),
      },
    );
  }
}
