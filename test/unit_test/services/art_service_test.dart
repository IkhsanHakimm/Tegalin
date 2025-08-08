import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/services/Art_service.dart';
import 'package:capstone/model/art.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// Import file mock yang dihasilkan
import 'art_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  group('ArtService', () {
    late MockClient mockClient;
    late ArtService artService;

    setUp(() {
      mockClient = MockClient(); // Menggunakan mock yang dihasilkan
      artService = ArtService(client: mockClient);
    });

    test('returns a list of Art if the http call completes successfully',
        () async {
      final mockResponse = jsonEncode({
        "data": [
          {
            "name": "Tari Endel",
            "description": "Leonardo da Vinci",
            "history": "lorem ipsum",
            "characteristic": "orem ipsum",
            "image_url": "assets/images/test_image.jpg"
          },
          {
            "name": "Batik Tegalan",
            "description": "Vincent van Gogh",
            "history": "lorem ipsum",
            "characteristic": "lorem ipsum",
            "image_url": "assets/images/test_image.jpg"
          }
        ]
      });

      when(mockClient.get(Uri.parse('http://localhost:5000/arts/api')))
          .thenAnswer((_) async => http.Response(mockResponse, 200));

      final arts = await artService.fetchArts();

      expect(arts, isA<List<Art>>());
      expect(arts.length, 2);
      expect(arts.first.name, 'Tari Endel');
    });

    test('throws an exception if the http call returns a server error',
        () async {
      final mockErrorResponse =
          jsonEncode({"message": "Internal Server Error"});

      when(mockClient.get(Uri.parse('http://localhost:5000/arts/api')))
          .thenAnswer((_) async => http.Response(mockErrorResponse, 500));

      expect(() => artService.fetchArts(), throwsException);
    });

    test('throws an exception if the http call fails with unknown status',
        () async {
      when(mockClient.get(Uri.parse('http://localhost:5000/arts/api')))
          .thenAnswer((_) async => http.Response('Not Found', 404));

      expect(() => artService.fetchArts(), throwsException);
    });
  });
}
