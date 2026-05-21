import '../model/user.dart';

class UserController {
  final List<User> _users = [];

  List<User> get users => _users;

  void sortByPrenom() {
    _users.sort((a, b) => a.prenom.compareTo(b.prenom));
  }

  void removeUserAt(int index) {
    _users.removeAt(index);
  }

  void addUser(String nom, String prenom) {
    _users.add(User('0', nom, prenom, '', '', ''));
    sortByPrenom();
  }
}
