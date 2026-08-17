import 'package:flutter_riverpod/flutter_riverpod.dart';

/// État du filtre et du tri appliqué au catalogue.
class FiltreEtat {
  final String recherche;
  final String categorie;
  final String tri;

  const FiltreEtat({
    this.recherche = '',
    this.categorie = 'Toutes',
    this.tri = 'nom',
  });

  /// Renvoie une copie avec les valeurs modifiées.
  FiltreEtat copie({String? recherche, String? categorie, String? tri}) {
    return FiltreEtat(
      recherche: recherche ?? this.recherche,
      categorie: categorie ?? this.categorie,
      tri: tri ?? this.tri,
    );
  }
}

/// Notifier qui garde en mémoire le filtre et le tri courants.
class FiltreNotifier extends StateNotifier<FiltreEtat> {
  FiltreNotifier() : super(const FiltreEtat());

  void changerRecherche(String valeur) {
    state = state.copie(recherche: valeur);
  }

  void changerCategorie(String valeur) {
    state = state.copie(categorie: valeur);
  }

  void changerTri(String valeur) {
    state = state.copie(tri: valeur);
  }
}

/// Provider du filtre (StateNotifierProvider).
final filtreProvider = StateNotifierProvider<FiltreNotifier, FiltreEtat>(
  (ref) => FiltreNotifier(),
);
