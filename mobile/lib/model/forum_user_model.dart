class ForumUserModel {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String tel;

  ForumUserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.tel,
  });

  factory ForumUserModel.fromJson(Map<String, dynamic> json) {
    return ForumUserModel(
      id: json['id'] ?? 0,
      firstName: json['prenom'] ?? '',
      lastName: json['nom'] ?? '',
      email: json['email'] ?? '',
      tel: json['tel'] ?? '',
    );
  }

}
