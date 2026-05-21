import 'package:flutter/material.dart';
import '../api/badge_api.dart';
import '../model/badge_model.dart';

class BadgeScreen extends StatefulWidget {
  const BadgeScreen({super.key});

  @override
  State<BadgeScreen> createState() => _BadgeScreenState();
}

class _BadgeScreenState extends State<BadgeScreen> {
  late Future<List<BadgeModel>> _badges;

  @override
  void initState() {
    super.initState();
    _badges = fetchBadges();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Badges')),
      body: FutureBuilder<List<BadgeModel>>(
        future: _badges,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          } else {
            final badges = snapshot.data!;
            return ListView.builder(
              itemCount: badges.length,
              itemBuilder: (context, index) {
                final badge = badges[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    title: Text(badge.nom),
                    subtitle: Text(badge.description),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
