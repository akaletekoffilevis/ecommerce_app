/// Modèle de données d'un produit.
///
/// Simple objet sans widget : il stocke les infos d'un produit
/// et sait se construire depuis le JSON local (séparation UI / données).
class Produit {
  final String id;
  final String nom;
  final String categorie;
  final double prix;
  final String description;

  /// Emoji affiché à la place d'une vraie image.
  final String emoji;

  /// Couleur d'affichage (valeur d'un int, ex: 0xFFEF6C00).
  final int couleur;

  const Produit({
    required this.id,
    required this.nom,
    required this.categorie,
    required this.prix,
    required this.description,
    required this.emoji,
    required this.couleur,
  });

  /// Construit un produit depuis une entrée du fichier JSON.
  factory Produit.fromJson(Map<String, dynamic> json) {
    return Produit(
      id: json['id'] as String,
      nom: json['nom'] as String,
      categorie: json['categorie'] as String,
      prix: (json['prix'] as num).toDouble(),
      description: json['description'] as String,
      emoji: json['emoji'] as String,
      couleur: json['couleur'] as int,
    );
  }
}
