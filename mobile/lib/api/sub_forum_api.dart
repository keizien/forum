import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../model/sub_forum_model.dart';

class SubForumApi {
  final String baseUrl = dotenv.env['API_BASE_URL']!;

  Future<List<SubForumModel>> fetchSubForums(int forumId) async {
    final url = "$baseUrl/s_forums";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> members = data['member'] ?? [];

      return members
          .map((item) => SubForumModel.fromJson(item))
          .where((sub) => sub.forumId == forumId)
          .toList();
    } else {
      throw Exception('Erreur HTTP ${response.statusCode}');
    }
  }
}