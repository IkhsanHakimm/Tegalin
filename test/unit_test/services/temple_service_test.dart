import 'package:capstone/model/temple.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/services/temple_service.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'temple_service_test.mocks.dart';

// Import file mock yang dihasilkan

@GenerateMocks([http.Client])
void main() {
  group('Store Service', () {
    late MockClient mockClient;
    late TempleService templeService;

    setUp(() {
      mockClient = MockClient(); // Menggunakan mock yang dihasilkan
      templeService = TempleService(client: mockClient);
    });

    test('returns a list of store if the http call completes successfully',
        () async {
      final mockResponse = jsonEncode({
        "data": [
          {
            "name": "museum semedo",
            "description": "museum arkeolog dan fosil",
            "location": "semedo",
            "open": "08:30",
            "close": "15:30",
            "contact": "+6281995243438",
            "image_url":
                "http://localhost:5000/temples/images/museum_semedo.png"
          }
        ]
      });

      when(mockClient.get(Uri.parse('http://localhost:5000/temples/api')))
          .thenAnswer((_) async => http.Response(mockResponse, 200));

      final temples = await templeService.fetchTemples();

      expect(temples, isA<List<Temple>>());
      expect(temples.first.name, 'museum semedo');
    });

    test('throws an exception if the http call returns a server error',
        () async {
      final mockErrorResponse =
          jsonEncode({"message": "Internal Server Error"});

      when(mockClient.get(Uri.parse('http://localhost:5000/temples/api')))
          .thenAnswer((_) async => http.Response(mockErrorResponse, 500));

      expect(() => templeService.fetchTemples(), throwsException);
    });

    test('throws an exception if the http call fails with unknown status',
        () async {
      when(mockClient.get(Uri.parse('http://localhost:5000/temples/api')))
          .thenAnswer((_) async => http.Response('Not Found', 404));

      expect(() => templeService.fetchTemples(), throwsException);
    });
  });
}
