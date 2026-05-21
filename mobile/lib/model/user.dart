class User {
  String _id;
  String _nom; // attributs privés
  String _prenom;
  String _telephone;
  String _adresse;
  String _ville;
  User(this._id, this._nom, this._prenom, this._telephone, this._adresse, this._ville); // constructeur de la classe
  String get id => _id;
  String get nom => _nom; // accesseur permettant de récupérer le nom
  String get prenom => _prenom;
  String get telephone => _telephone;
  String get adresse => _adresse;
  String get ville => _ville;

set id(String value) {
    if (value.isNotEmpty) {
      _id = value;
    }
  }

  set nom(String value) {
    // accesseur permettant d’attribuer une valeur au nom
    if (value.isNotEmpty) {
      _nom = value;
    }
  }

  set prenom(String value) {
    if (value.isNotEmpty) {
      _prenom = value;
    }
  }

  set telephone(String value) {
    if (value.isNotEmpty) {
      _telephone = value;
    }
  }

  set adresse(String value) {
    if (value.isNotEmpty) {
      _adresse = value;
    }
  }

  set ville(String value) {
    if (value.isNotEmpty) {
      _ville = value;
    }
  }
}

class UserModel {
  // Identifiant unique du message
  final int id;
  // Titre du message
  final String email;
  // Date et heure de publication du message

  final String name;

  final String firstName;

  final String tel;

  // Constructeur principal : permet de créer un objet MessageModel
  UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.firstName,
    required this.tel
  });
  // Méthode usine (factory) permettant de créer un MessageModel
  // à partir d’une structure JSON reçue depuis l’API
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      // Récupère l'id du message, ou 0 si non fourni
      id: json['id'] ?? 0,
      // Récupère le titre dans la clé API 'titre'
      email: json['email'] ?? '',
      // Convertit la chaîne 'datePoste' en objet DateTime

      name: json['nom'] ?? '',

      firstName: json['prenom'] ?? '',

      tel: json['tel'] ?? '',
    );
  }
}
