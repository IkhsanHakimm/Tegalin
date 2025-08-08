import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/services/event_service.dart';
import 'package:capstone/model/event.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// Import file mock yang dihasilkan

import 'event_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  group('eventService', () {
    late MockClient mockClient;
    late EventService eventService;

    setUp(() {
      mockClient = MockClient(); // Menggunakan mock yang dihasilkan
      eventService = EventService(client: mockClient);
    });

    test('returns a list of Art if the http call completes successfully',
        () async {
      final mockResponse = jsonEncode({
        "data": [
          {
            "name": "Pagelaran Wayang Slawi",
            "description":
                "Pagelaran ini sebagai hiburan bagi masyarakat yang berlibur di Taman Rakyat Slawi",
            "date": "15-12-2024",
            "location": "Taman Rakyat Slawi",
            "time": "19:30",
            "contact": "+628199323",
            "image_url": "http://localhost:5000/events/images/wayang_golek.jpg",
          },
          {
            "name": "Lari Sehat ",
            "description":
                "Pagelaran ini sebagai hiburan bagi masyarakat yang berlibur di Taman Rakyat Slawi",
            "date": "15-12-2024",
            "location": "Taman Rakyat Slawi",
            "time": "19:30",
            "contact": "+628199323",
            "image_url": "http://localhost:5000/events/images/wayang_golek.jpg",
          }
        ]
      });

      when(mockClient.get(Uri.parse('http://localhost:5000/events/api')))
          .thenAnswer((_) async => http.Response(mockResponse, 200));

      final events = await eventService.fetchEvents();

      expect(events, isA<List<Event>>());
      expect(events.first.name, 'Pagelaran Wayang Slawi');
    });

    test('throws an exception if the http call returns a server error',
        () async {
      final mockErrorResponse =
          jsonEncode({"message": "Internal Server Error"});

      when(mockClient.get(Uri.parse('http://localhost:5000/events/api')))
          .thenAnswer((_) async => http.Response(mockErrorResponse, 500));

      expect(() => eventService.fetchEvents(), throwsException);
    });

    test('throws an exception if the http call fails with unknown status',
        () async {
      when(mockClient.get(Uri.parse('http://localhost:5000/events/api')))
          .thenAnswer((_) async => http.Response('Not Found', 404));

      expect(() => eventService.fetchEvents(), throwsException);
    });
  });
}
