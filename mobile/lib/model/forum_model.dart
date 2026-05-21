class ForumModel {
  final int id;
  final String nom;
  final String description;

  ForumModel({
    required this.id,
    required this.nom,
    required this.description,
  });

  factory ForumModel.fromJson(Map<String, dynamic> json) {
    return ForumModel(
      id: json['id'] ?? 0,
      nom: json['nom'] ?? '',
      description: json['description'] ?? '',
    );
  }
}
