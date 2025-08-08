import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PredictService {
  final String baseUrl;

  PredictService({required this.baseUrl});

  Future<Map<String, dynamic>> predict(File image) async {
    final url = Uri.parse('$baseUrl/predict'); // Ganti dengan endpoint Flask
    final request = http.MultipartRequest('POST', url);

    // Tambahkan gambar ke request
    request.files.add(await http.MultipartFile.fromPath('file', image.path));

    final response = await request.send();
    if (response.statusCode == 200) {
      final responseData = await http.Response.fromStream(response);
      return jsonDecode(responseData.body); // Decode respons JSON
    } else {
      throw Exception('Gagal memproses prediksi: ${response.statusCode}');
    }
  }
}
