import 'dart:convert';
import 'package:http/http.dart' as http;

class FeedbackService {
  // Base URL untuk endpoint feedback
  static const String _baseUrl = 'https://013d-182-2-47-118.ngrok-free.app/feedback';

  // Fungsi untuk mengirimkan feedback
  Future<bool> sendFeedback(String feedback) async {
    try {
      // Data yang akan dikirimkan ke server
      final Map<String, dynamic> body = {
        'feedback': feedback,
      };

      // Request HTTP POST
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(body),
      );

      // Cek status response
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true; // Feedback berhasil dikirim
      } else {
        print('Error: ${response.statusCode} - ${response.body}');
        return false; // Gagal mengirim feedback
      }
    } catch (e) {
      print('Exception occurred: $e');
      return false; // Kesalahan koneksi atau lainnya
    }
  }
}

