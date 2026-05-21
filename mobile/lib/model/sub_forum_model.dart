class SubForumModel {
  final int id;
  final String nom;
  final String description;
  final int forumId;

  SubForumModel({
    required this.id,
    required this.nom,
    required this.description,
    required this.forumId,
  });

  factory SubForumModel.fromJson(Map<String, dynamic> json) {
    // On essaie de récupérer l'ID du forum depuis l'objet 'forum'
    // ou depuis un champ 'forumId' si l'API le renvoie directement
    int extractedForumId = 0;
    
    // Détection ultra-flexible du forum_id
    if (json['forum'] is Map) {
      extractedForumId = json['forum']['id'] ?? 0;
    } else if (json['forum'] != null) {
      // Si forum est une chaîne (ex: "/api/forums/2")
      String forumStr = json['forum'].toString();
      RegExp regExp = RegExp(r'(\d+)$');
      Match? match = regExp.firstMatch(forumStr);
      if (match != null) {
        extractedForumId = int.tryParse(match.group(1)!) ?? 0;
      }
    } else if (json['forumId'] != null) {
      extractedForumId = int.tryParse(json['forumId'].toString()) ?? 0;
    } else if (json['forum_id'] != null) {
      extractedForumId = int.tryParse(json['forum_id'].toString()) ?? 0;
    }

    return SubForumModel(
      id: json['id'] ?? 0,
      nom: json['nom'] ?? '',
      description: json['description'] ?? '',
      forumId: extractedForumId,
    );
  }
}