// lib/services/Art_service.dart
import 'dart:convert';
import 'package:capstone/model/store.dart';
import 'package:http/http.dart' as http;

class StoreService {
  static const String _baseUrl = 'https://013d-182-2-47-118.ngrok-free.app/stores/api';
  final http.Client client;
  StoreService({http.Client? client}) : client = client ?? http.Client();

  Future<List<Store>> fetchStores() async {
    final response = await client.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final parsed = json.decode(response.body);
      return (parsed['data'] as List)
          .map((json) => Store.fromJson(json))
          .toList();
    } else if (response.statusCode == 500) {
      final errorResponse = json.decode(response.body);
      throw Exception('Server error: ${errorResponse["message"]}');
    } else {
      throw Exception('Failed to load Arts');
    }
  }
}
