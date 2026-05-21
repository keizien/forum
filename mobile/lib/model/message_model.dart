class MessageModel {
  // Identifiant unique du message
  final int id;
  // Titre du message
  final String title;
  // Contenu du message
  final String content;
  // Date et heure de publication du message
  final DateTime postedAt;
  // Nom de l’auteur du message
  final String userLastName;
  // Prénom de l’auteur du message
  final String userFirstName;
  // Identifiant du message parent s’il s’agit d’une réponse (peut être null)
  final int? parentId;
  // Identifiant du sous-forum lié au message
  final int subForumId;
  // Constructeur principal : permet de créer un objet MessageModel
  MessageModel({
    required this.id,
    required this.title,
    required this.content,
    required this.postedAt,
    required this.userLastName,
    required this.userFirstName,
    required this.subForumId,
    this.parentId,
  });
  // Méthode usine (factory) permettant de créer un MessageModel
  // à partir d’une structure JSON reçue depuis l’API
  factory MessageModel.fromJson(Map<String, dynamic> json) {
    // Récupère l’objet "user" dans le JSON, ou un objet vide si absent
    final user = json['user'] ?? {};

    // Détection ultra-flexible du sforum_id pour le filtrage.
    int extractedSubForumId = 0;

    int extractIdFromDynamic(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is String) {
        final direct = int.tryParse(value);
        if (direct != null) return direct;
        final match = RegExp(r'(\d+)$').firstMatch(value);
        if (match != null) {
          return int.tryParse(match.group(1)!) ?? 0;
        }
        return 0;
      }
      if (value is Map<String, dynamic>) {
        return extractIdFromDynamic(value['id'] ?? value['@id']);
      }
      return 0;
    }

    final possibleKeys = [
      'sforum_id',
      's_forum_id',
      'subforum_id',
      'sub_forum_id',
      'sforum',
      's_forum',
      'sForum',
      'subForum',
      'sub_forum',
    ];

    for (final key in possibleKeys) {
      final value = json[key];
      final parsedId = extractIdFromDynamic(value);
      if (parsedId > 0) {
        extractedSubForumId = parsedId;
        break;
      }
    }

    return MessageModel(
      // Récupère l'id du message, ou 0 si non fourni
      id: json['id'] ?? 0,
      // Récupère le titre dans la clé API 'titre'
      title: json['titre'] ?? '',
      // Récupère le contenu dans la clé API 'contenu'
      content: json['contenu'] ?? '',
      // Convertit la chaîne 'datePoste' en objet DateTime
      postedAt: DateTime.parse(json['datePoste']),
      // Récupère le nom de l'auteur
      userLastName: user['nom'] ?? '',
      // Récupère le prénom de l'auteur
      userFirstName: user['prenom'] ?? '',
      // Identifiant du sous-forum
      subForumId: extractedSubForumId,
      // Si "parent" existe :
      parentId: json['parent'] != null
          ? int.parse(json['parent']['@id'].split('/').last)
          : null,
    );
  }
}
