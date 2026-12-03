class Vetement {
  final String id;
  final String titre;
  final String categorie;
  final String taille;
  final String marque;
  final double prix;
  final String image;

  Vetement({
    required this.id,
    required this.titre,
    required this.categorie,
    required this.taille,
    required this.marque,
    required this.prix,
    required this.image,
  });

  factory Vetement.fromMap(String id, Map<String, dynamic> data) {
    return Vetement(
      id: id,
      titre: data['title'] ?? '',
      categorie: data['category'] ?? '',
      taille: data['size'] ?? '',
      marque: data['brand'] ?? '',
      prix: (data['price'] ?? 0).toDouble(),
      image: data['image'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': titre,
      'category': categorie,
      'size': taille,
      'brand': marque,
      'price': prix,
      'image': image,
    };
  }
}