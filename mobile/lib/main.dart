import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:forum/model/list.dart';
import 'package:forum/screens/home_screen.dart';
import 'package:forum/screens/about_screen.dart';
import 'package:forum/screens/register_screen.dart';
import 'package:forum/screens/login_screen.dart';
import 'package:forum/screens/ink_well_screen.dart';
import 'package:forum/screens/2nd_screen.dart';
import 'package:forum/screens/user_screen.dart';
import 'package:forum/screens/liste_screen.dart';
import 'package:forum/screens/add_item_screen.dart';
import 'package:forum/screens/messages_screen.dart';
import 'package:forum/screens/forum_selection_screen.dart';
import 'package:forum/screens/user_detail_screen.dart';
import 'package:forum/providers/auth_provider.dart';
import 'package:forum/screens/profil_screen.dart';
import 'package:forum/screens/badge_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: 'assets/.env.local');

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ListeModel()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Forum',
      theme: ThemeData(
        useMaterial3: true,
        appBarTheme: const AppBarTheme(backgroundColor: Colors.indigo),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/about': (context) => const AboutScreen(),
        '/register': (context) => RegisterScreen(),
        '/login': (context) => LoginScreen(),
        '/ink_well': (context) => const InkWellTest(),
        '/2nd_screen': (context) => const SecondScreen(),
        '/user_screen': (context) => const UserListScreen(),
        '/liste_screen': (context) => const ListeScreen(),
        '/add_item_screen': (context) => const AddItemScreen(),
        '/messages_screen': (context) => const MessagesScreen(),
        '/forum_selection': (context) => const ForumSelectionScreen(),
        '/userinfo': (context) => const UserInfoScreen(),
        '/profil': (context) => const ProfilScreen(),
        '/badges': (context) => const BadgeScreen(),
      },
    );
  }
}
