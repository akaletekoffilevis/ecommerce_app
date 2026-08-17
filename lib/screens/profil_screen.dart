import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/profil_provider.dart';

/// Écran de profil utilisateur (données fictives).
///
/// Affiche les informations du compte et un bouton pour les modifier
/// via une boîte de dialogue.
class ProfilScreen extends ConsumerWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profil = ref.watch(profilProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Carte d'identité avec la première lettre du prénom.
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    child: Text(
                      profil.nom.isEmpty ? '?' : profil.nom[0],
                      style: const TextStyle(fontSize: 32),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(profil.nom,
                      style: Theme.of(context).textTheme.titleLarge),
                  Text(profil.email,
                      style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 4),
                  Text(profil.ville,
                      style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Quelques statistiques fictives.
          Card(
            child: ListTile(
              leading: const Icon(Icons.receipt_long),
              title: const Text('Commandes passées'),
              trailing: Text('${profil.nombreCommandes}',
                  style: Theme.of(context).textTheme.titleMedium),
            ),
          ),
          const ListTile(
            leading: Icon(Icons.local_shipping),
            title: Text('Livraison standard'),
            trailing: Text('Gratuite'),
          ),
          const ListTile(
            leading: Icon(Icons.card_giftcard),
            title: Text('Programme fidélité'),
            trailing: Text('Gold'),
          ),
          const SizedBox(height: 16),

          // Bouton pour modifier le profil (simple boîte de dialogue).
          FilledButton.tonalIcon(
            onPressed: () => _modifierProfil(context, ref, profil),
            icon: const Icon(Icons.edit),
            label: const Text('Modifier mon profil'),
          ),
        ],
      ),
    );
  }

  /// Affiche une boîte de dialogue avec les champs à modifier.
  Future<void> _modifierProfil(
      BuildContext context, WidgetRef ref, Profil profil) async {
    final nomController = TextEditingController(text: profil.nom);
    final emailController = TextEditingController(text: profil.email);
    final villeController = TextEditingController(text: profil.ville);

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Modifier le profil'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nomController,
              decoration: const InputDecoration(labelText: 'Nom'),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: villeController,
              decoration: const InputDecoration(labelText: 'Ville'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () {
              ref.read(profilProvider.notifier).mettreAJour(
                    nom: nomController.text.trim(),
                    email: emailController.text.trim(),
                    ville: villeController.text.trim(),
                  );
              Navigator.pop(context);
            },
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    );
  }
}
