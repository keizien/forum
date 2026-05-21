import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../model/message_model.dart';

class MessageApi {
  final String baseUrl = dotenv.env['API_BASE_URL']!;

  Future<List<MessageModel>> fetchMessages({int? subForumId}) async {
    final response = await http.get(Uri.parse("$baseUrl/messages"));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> members = data['member'] ?? [];

      final allMessages =
          members.map((item) => MessageModel.fromJson(item)).toList();

      if (subForumId == null) {
        return allMessages;
      }

      final subForumResponse =
          await http.get(Uri.parse("$baseUrl/s_forums/$subForumId"));

      if (subForumResponse.statusCode != 200) {
        throw Exception('Erreur HTTP ${subForumResponse.statusCode}');
      }

      final Map<String, dynamic> subForumData =
          json.decode(subForumResponse.body);
      final List<dynamic> messageRefs = subForumData['messages'] ?? [];

      int extractMessageId(dynamic value) {
        if (value == null) return 0;
        if (value is int) return value;
        if (value is String) {
          final direct = int.tryParse(value);
          if (direct != null) return direct;
          final match = RegExp(r'(\d+)$').firstMatch(value);
          return match != null ? int.tryParse(match.group(1)!) ?? 0 : 0;
        }
        if (value is Map<String, dynamic>) {
          return extractMessageId(value['id'] ?? value['@id']);
        }
        return 0;
      }

      final allowedMessageIds = messageRefs
          .map(extractMessageId)
          .where((id) => id > 0)
          .toSet();

      return allMessages
          .where((message) => allowedMessageIds.contains(message.id))
          .toList();
    } else {
      throw Exception('Erreur HTTP ${response.statusCode}');
    }
  }
}
