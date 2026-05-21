import 'package:flutter/foundation.dart'; // nécessaire pour utiliser ChangeNotifier

class ListeModel with ChangeNotifier {
  final List<String> _items = [];
  List<String> get items => _items;
  void ajouter(String item) {
    _items.add(item);
    notifyListeners(); // Actualise tous les widgets abonnés
  }

  void supprimer(int index) {
    _items.removeAt(index);
    notifyListeners();
  }
}
