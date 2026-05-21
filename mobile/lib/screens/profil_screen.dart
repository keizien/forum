import 'package:flutter/material.dart';
import 'package:forum/widgets/myscaffold.dart';
import 'package:forum/utils/secure_storage.dart';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  final SecureStorage secureStorage = SecureStorage();
  late Future<Map<String, String?>> _credentialsFuture;

  @override
  void initState() {
    super.initState();
    _credentialsFuture = _loadCredentials();
  }

  Future<Map<String, String?>> _loadCredentials() async {
    return secureStorage.readCredentials();
  }

  @override
  Widget build(BuildContext context) {
    return MyScaffold(
      name: 'Profile',
      body: Center(
        child: FutureBuilder<Map<String, String?>>(
          future: _credentialsFuture,
          builder: (context, snapshot) {
            final credentials = snapshot.data;
            final firstName = (credentials?['firstName'] ?? '').trim();
            final lastName = (credentials?['lastName'] ?? '').trim();
            final fullName = '$firstName $lastName'.trim();

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.account_circle, size: 100, color: Colors.blueAccent),
                const SizedBox(height: 20),
                const Text(
                  'Email:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  credentials?['email'] ?? 'N/A',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 50),
                const Text(
                  'Nom et prénom:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  fullName.isEmpty ? 'N/A' : fullName,
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
