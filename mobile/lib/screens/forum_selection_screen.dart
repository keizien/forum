import 'package:flutter/material.dart';
import '../api/forum_api.dart';
import '../model/forum_model.dart';
import 'sub_forum_selection_screen.dart';

class ForumSelectionScreen extends StatefulWidget {
  const ForumSelectionScreen({super.key});

  @override
  State<ForumSelectionScreen> createState() => _ForumSelectionScreenState();
}

class _ForumSelectionScreenState extends State<ForumSelectionScreen> {
  late Future<List<ForumModel>> futureForums;

  @override
  void initState() {
    super.initState();
    futureForums = ForumApi().fetchForums();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choisir un Forum'),
      ),
      body: FutureBuilder<List<ForumModel>>(
        future: futureForums,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucun forum trouvé.'));
          }

          final forums = snapshot.data!;

          return ListView.builder(
            itemCount: forums.length,
            itemBuilder: (context, index) {
              final forum = forums[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(
                    forum.nom,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(forum.description),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SubForumSelectionScreen(
                          forumId: forum.id,
                          forumName: forum.nom,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
