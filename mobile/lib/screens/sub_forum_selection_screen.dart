import 'package:flutter/material.dart';
import '../api/sub_forum_api.dart';
import '../model/sub_forum_model.dart';
import 'messages_screen.dart';

class SubForumSelectionScreen extends StatefulWidget {
  final int forumId;
  final String forumName;

  const SubForumSelectionScreen({
    super.key,
    required this.forumId,
    required this.forumName,
  });

  @override
  State<SubForumSelectionScreen> createState() => _SubForumSelectionScreenState();
}

class _SubForumSelectionScreenState extends State<SubForumSelectionScreen> {
  late Future<List<SubForumModel>> futureSubForums;

  @override
  void initState() {
    super.initState();
    futureSubForums = SubForumApi().fetchSubForums(widget.forumId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sous-forums : ${widget.forumName}'),
      ),
      body: FutureBuilder<List<SubForumModel>>(
        future: futureSubForums,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucun sous-forum trouvé.'));
          }

          final subForums = snapshot.data!;

          return ListView.builder(
            itemCount: subForums.length,
            itemBuilder: (context, index) {
              final sub = subForums[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(
                    sub.nom,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(sub.description),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MessagesScreen(
                          subForumId: sub.id,
                          subForumName: sub.nom,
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