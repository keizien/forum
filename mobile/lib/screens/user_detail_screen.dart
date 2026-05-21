import 'package:flutter/material.dart';
import '../model/forum_user_model.dart';

class UserInfoScreen extends StatefulWidget {
  const UserInfoScreen({super.key});
  @override
  State<StatefulWidget> createState() {
    return _UserInfoScreen();
  }
}

class _UserInfoScreen extends State<UserInfoScreen> {
  @override
  Widget build(BuildContext context) {
    final user = ModalRoute.of(context)?.settings.arguments as ForumUserModel?;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${user!.firstName} ${user.lastName}',
          style: const TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context, 'test');
          },
          icon: const BackButton(),
          color: const Color.fromRGBO(255, 255, 255, 1),
        ),
        elevation: 10.0,
        centerTitle: true,
      ),
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      body: Column(
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.phone, color: Colors.indigo),
              title: Text('Téléphone \n ${user.tel}'),
            ),
          ),
        ],
      ),
    );
  }
}