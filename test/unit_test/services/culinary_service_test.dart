import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/services/culinary_service.dart';
import 'package:capstone/model/culinary.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'culinary_service_test.mocks.dart';

// Import file mock yang dihasilkan

@GenerateMocks([http.Client])
void main() {
  group('Culinary Service', () {
    late MockClient mockClient;
    late CulinaryService culinaryService;

    setUp(() {
      mockClient = MockClient(); // Menggunakan mock yang dihasilkan
      culinaryService = CulinaryService(client: mockClient);
    });

    test('returns a list of Art if the http call completes successfully',
        () async {
      final mockResponse = jsonEncode({
        "data": [
          {
            "name": "Soto Tauco",
            "description":
                "Sesuai namanya, ciri khas soto Tegal ini adalah sambal tauco.",
            "image_url":
                "http://localhost:5000/culinaries/images/soto_tauco.jpg"
          }
        ]
      });

      when(mockClient.get(Uri.parse('http://localhost:5000/culinaries/api')))
          .thenAnswer((_) async => http.Response(mockResponse, 200));

      final culinaries = await culinaryService.fetchCulinaries();

      expect(culinaries, isA<List<Culinary>>());
      expect(culinaries.first.name, 'Soto Tauco');
    });

    test('throws an exception if the http call returns a server error',
        () async {
      final mockErrorResponse =
          jsonEncode({"message": "Internal Server Error"});

      when(mockClient.get(Uri.parse('http://localhost:5000/culinaries/api')))
          .thenAnswer((_) async => http.Response(mockErrorResponse, 500));

      expect(() => culinaryService.fetchCulinaries(), throwsException);
    });

    test('throws an exception if the http call fails with unknown status',
        () async {
      when(mockClient.get(Uri.parse('http://localhost:5000/culinaries/api')))
          .thenAnswer((_) async => http.Response('Not Found', 404));

      expect(() => culinaryService.fetchCulinaries(), throwsException);
    });
  });
}
