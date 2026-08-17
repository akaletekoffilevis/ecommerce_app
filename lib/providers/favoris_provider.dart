import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Notifier des favoris.
///
/// Les identifiants des produits favoris sont sauvegardés sur l'appareil
/// avec `shared_preferences` : ils restent après le redémarrage de l'app.
class FavorisNotifier extends StateNotifier<List<String>> {
  FavorisNotifier() : super(const []) {
    _charger();
  }

  /// Recharge les favoris sauvegardés au démarrage.
  Future<void> _charger() async {
    final preferences = await SharedPreferences.getInstance();
    state = preferences.getStringList('favoris') ?? [];
  }

  /// Vérifie si un produit est en favori.
  bool estFavori(String id) => state.contains(id);

  /// Ajoute ou retire un produit des favoris, puis sauvegarde.
  Future<void> basculer(String id) async {
    final preferences = await SharedPreferences.getInstance();
    if (state.contains(id)) {
      state = state.where((e) => e != id).toList();
    } else {
      state = [...state, id];
    }
    await preferences.setStringList('favoris', state);
  }
}

/// Provider des favoris (StateNotifierProvider).
final favorisProvider = StateNotifierProvider<FavorisNotifier, List<String>>(
  (ref) => FavorisNotifier(),
);
