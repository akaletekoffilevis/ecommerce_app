# E-commerce App - Flutter + Riverpod

Application e-commerce complète avec Riverpod comme unique solution de state management. Données mockées en JSON local.

## Fonctionnalités

| Fonctionnalité | Description |
|---|---|
| **Catalogue produits** | Liste avec grille responsive + écran détail complet |
| **Panier d'achat** | Ajout, suppression, modification quantité, prix total |
| **Favoris persistés** | SharedPreferences — survivent au redémarrage |
| **Filtrage et tri** | Par catégorie (chips) + tri (nom, prix croissant/décroissant) + recherche texte |
| **Profil utilisateur** | Avatar, infos, édition via dialog, stats fictives |
| **Navigation** | 4 onglets (Boutique, Favoris, Panier, Profil) avec badge panier |
| **Animations** | AnimatedScale sur le bouton "Ajouter au panier" (bonus) |

## Architecture

```
lib/
├── main.dart                     # Point d'entrée, ProviderScope, routes
├── models/
│   ├── produit.dart              # Modèle immutable Produit
│   └── profil.dart               # Modèle immutable Profil
├── services/
│   ├── catalogue_service.dart    # Chargement JSON async (assets)
│   └── profil_service.dart       # Profil mock simulé
├── providers/
│   ├── catalogue_provider.dart   # FutureProvider + produitsFiltresProvider (dérivé)
│   ├── filtre_provider.dart      # StateNotifier<FiltreEtat> (recherche, catégorie, tri)
│   ├── favoris_provider.dart     # StateNotifier + SharedPreferences
│   ├── panier_provider.dart      # StateNotifier + total computed provider
│   └── profil_provider.dart      # StateNotifier<Profil>
├── screens/
│   ├── home_shell.dart           # NavigationBar + IndexedStack
│   ├── catalogue_screen.dart     # ProduitGrid + chips catégorie + dropdown tri
│   ├── detail_screen.dart        # Détail produit + animation bouton panier
│   ├── favoris_screen.dart       # Liste favoris persistés
│   ├── panier_screen.dart        # Gestion quantité + total + commander
│   └── profil_screen.dart        # Avatar + infos + édition dialog
└── widgets/
    ├── produit_card.dart         # Carte réutilisable (emoji, prix, cœur)
    ├── etat_chargement.dart      # CircularProgressIndicator centré
    ├── etat_erreur.dart          # Message erreur + bouton réessayer
    └── etat_vide.dart            # Icône + titre + sous-titre
```

## Providers (7+)

| Provider | Type | Description |
|---|---|---|
| `catalogueProvider` | `FutureProvider` | Chargement async du JSON produits |
| `filtreProvider` | `StateNotifierProvider` | État du filtre (recherche, catégorie, tri) |
| `produitsFiltresProvider` | `Provider` (dérivé) | Liste filtrée/triée selon filtre courant |
| `favorisProvider` | `StateNotifierProvider` | IDs favoris + persistence SharedPreferences |
| `panierProvider` | `StateNotifierProvider` | Articles panier + quantité |
| `panierTotalProvider` | `Provider` (computed) | Prix total du panier |
| `profilProvider` | `StateNotifierProvider` | Données profil mock |

## Stack technique

| Outil | Usage |
|---|---|
| Flutter 3.12+ | Framework |
| Riverpod 2.6+ | State management exclusif |
| go_router | Navigation (optionnel) |
| SharedPreferences | Persistance favoris |

## Exigences couvertes

- [x] Catalogue de produits (liste + détail)
- [x] Panier d'achat (ajout, suppression, quantité)
- [x] Système de favoris persisté localement
- [x] Filtrage et tri des produits
- [x] Écran de profil utilisateur (mock)
- [x] Riverpod exclusivement (7 providers)
- [x] Architecture en couches (models, services, providers, screens, widgets)
- [x] États de chargement et d'erreur gérés dans l'UI
- [x] AsyncValue pour les données asynchrones
- [x] Données mockées (JSON local)
- [x] Bonus: animation AnimatedScale

## Démarrage

```bash
flutter pub get
flutter run
```

## Tests

```bash
flutter test
```

8 tests (fumée widget + unitaires panier/favoris/filtres).

## Licence

MIT