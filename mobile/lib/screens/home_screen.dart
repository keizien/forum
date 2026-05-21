import 'package:flutter/material.dart';
import 'package:forum/widgets/myscaffold.dart';
import 'package:forum/screens/liste_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<StatefulWidget> createState() {
    return _HomeScreen();
  }
}

class _HomeScreen extends State<HomeScreen> {
  void btAbout() {
    Navigator.pushNamed(context, '/about');
  }

  void btRegister() {
    Navigator.pushNamed(context, '/register');
  }

  void btInkWell() {
    Navigator.pushNamed(context, '/ink_well');
  }

  void btUser() {
    Navigator.pushNamed(context, '/user_screen');
  }

  void btListePartagee() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ListeScreen()),
    );
  }

  void btAjouterListe() {
    Navigator.pushNamed(context, '/add_item_screen');
  }

   void btForum() {
    Navigator.pushNamed(context, '/forum_selection');
  }

  void btBadges() {
    Navigator.pushNamed(context, '/badges');
  }

  @override
  Widget build(BuildContext context) {
    return MyScaffold(
      name: 'Forum',
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () => btAbout(),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.deepPurple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("A propos"),
            ),
            ElevatedButton(
              onPressed: () => btInkWell(),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.deepPurple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("InkWell Test"),
            ),
            ElevatedButton(
              onPressed: () => btUser(),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.deepPurple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("User Screen"),
            ),
            ElevatedButton(
              onPressed: () => btListePartagee(),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.deepPurple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("Liste partagée"),
            ),
            ElevatedButton(
              onPressed: () => btAjouterListe(),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.deepPurple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("Ajouter des éléments à la liste"),
            ),
            ElevatedButton(
              onPressed: () => btForum
        (),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.deepPurple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("Choisir un forum et voir les messages"),
            ),
            ElevatedButton(
              onPressed: () => btBadges(),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.deepPurple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("Liste des badges"),
            ),
          ],
        ),
      ),
    );
  }
}
