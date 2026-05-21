import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:forum/model/list.dart';
import 'package:forum/screens/add_item_screen.dart';

class ListeScreen extends StatefulWidget {
  const ListeScreen({super.key});

  @override
  State<ListeScreen> createState() => _ListeScreenState();
}

class _ListeScreenState extends State<ListeScreen> {
  void _ouvrirFormulaireAjout() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => const AddItemScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> liste = context.watch<ListeModel>().items;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Liste partagée',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _ouvrirFormulaireAjout,
            icon: const Icon(Icons.add),
            tooltip: 'Ajouter',
          ),
        ],
      ),
      body: liste.isEmpty
          ? const Center(child: Text('Aucun élément'))
          : ListView.builder(
              itemCount: liste.length,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  title: Text(liste[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () =>
                        context.read<ListeModel>().supprimer(index),
                  ),
                );
              },
            ),
    );
  }
}
