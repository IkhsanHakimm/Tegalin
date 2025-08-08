import 'dart:convert';
import 'package:http/http.dart' as http;

class ChatbotService {
  final String baseUrl;

  ChatbotService({required this.baseUrl});

  /// Fungsi untuk mengirim pesan ke API Flask
  Future<String> sendMessage(String message) async {
    try {
      final url = Uri.parse('$baseUrl/api/chat'); // Endpoint API Flask
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'message': message}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['response'] ?? "Tidak ada respons dari chatbot.";
      } else {
        return "Error: ${response.statusCode} - ${response.body}";
      }
    } catch (e) {
      return "Terjadi kesalahan: $e";
    }
  }
}
