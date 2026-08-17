import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Profil de l'utilisateur (données fictives pour la démonstration).
class Profil {
  final String nom;
  final String email;
  final String ville;
  final int nombreCommandes;

  const Profil({
    this.nom = 'Awa Diallo',
    this.email = 'awa.diallo@email.com',
    this.ville = 'Dakar',
    this.nombreCommandes = 12,
  });
}

/// Notifier du profil : permet de modifier les informations.
class ProfilNotifier extends StateNotifier<Profil> {
  ProfilNotifier() : super(const Profil());

  void mettreAJour({
    required String nom,
    required String email,
    required String ville,
  }) {
    state = Profil(
      nom: nom,
      email: email,
      ville: ville,
      nombreCommandes: state.nombreCommandes,
    );
  }
}

/// Provider du profil (StateNotifierProvider).
final profilProvider = StateNotifierProvider<ProfilNotifier, Profil>(
  (ref) => ProfilNotifier(),
);
