import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/services/store_service.dart';
import 'package:capstone/model/store.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'store_service_test.mocks.dart';

// Import file mock yang dihasilkan

@GenerateMocks([http.Client])
void main() {
  group('Store Service', () {
    late MockClient mockClient;
    late StoreService storeService;

    setUp(() {
      mockClient = MockClient(); // Menggunakan mock yang dihasilkan
      storeService = StoreService(client: mockClient);
    });

    test('returns a list of store if the http call completes successfully',
        () async {
      final mockResponse = jsonEncode({
        "data": [
          {
            "name": "Es Lontrong Slawi",
            "category": "Es Lontrong",
            "open": "09:00",
            "close": "15:00",
            "location": "Slawi",
            "price": "5000",
            "contact": "+6285225397898",
            "image_url":
                "http://localhost:5000/stores/images/es_lontrong_slawi.jpg",
          }
        ]
      });

      when(mockClient.get(Uri.parse('http://localhost:5000/stores/api')))
          .thenAnswer((_) async => http.Response(mockResponse, 200));

      final stores = await storeService.fetchStores();

      expect(stores, isA<List<Store>>());
      expect(stores.first.name, 'Es Lontrong Slawi');
    });

    test('throws an exception if the http call returns a server error',
        () async {
      final mockErrorResponse =
          jsonEncode({"message": "Internal Server Error"});

      when(mockClient.get(Uri.parse('http://localhost:5000/stores/api')))
          .thenAnswer((_) async => http.Response(mockErrorResponse, 500));

      expect(() => storeService.fetchStores(), throwsException);
    });

    test('throws an exception if the http call fails with unknown status',
        () async {
      when(mockClient.get(Uri.parse('http://localhost:5000/stores/api')))
          .thenAnswer((_) async => http.Response('Not Found', 404));

      expect(() => storeService.fetchStores(), throwsException);
    });
  });
}
