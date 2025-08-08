import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/model/event.dart'; // Ganti dengan path sebenarnya ke file kelas Art

void main() {
  group('Model Event', () {
    test('Konstruktor harus menginisialisasi properti dengan benar', () {
      // Arrange
      const name = 'Pagelaran Wayang Slawi';
      const description =
          'Pagelaran ini sebagai hiburan bagi masyarakat yang berlibur di Taman Rakyat Slawi';
      const date = "15-12-2024";
      const location = "Taman Rakyat Slawi";
      const time = "19:30";
      const contact = "+628199323";
      const imageUrl = 'http://localhost:5000/events/images/wayang_golek.jpg';

      // Act
      final event = Event(
        name: name,
        description: description,
        date: date,
        location: location,
        time: time,
        contact: contact,
        imageUrl: imageUrl,
      );

      // Assert
      expect(event.name, equals(name));
      expect(event.description, equals(description));
      expect(event.date, equals(date));
      expect(event.location, equals(location));
      expect(event.time, equals(time));
      expect(event.contact, equals(contact));
      expect(event.imageUrl, equals(imageUrl));
    });

    test('fromJson harus membuat objek Event dari JSON Map', () {
      // Arrange
      final json = {
        'name': 'Pagelaran Wayang Slawi',
        'description':
            'Pagelaran ini sebagai hiburan bagi masyarakat yang berlibur di Taman Rakyat Slawi',
        'date': '15-12-2024',
        'location': 'Taman Rakyat Slawi',
        'time': '19:30',
        'contact': '+628199323',
        'image_url': 'http://localhost:5000/events/images/wayang_golek.jpg',
      };

      // Act
      final event = Event.fromJson(json);

      // Assert
      expect(event.name, equals(json['name']));
      expect(event.description, equals(json['description']));
      expect(event.date, equals(json['date']));
      expect(event.location, equals(json['location']));
      expect(event.time, equals(json['time']));
      expect(event.contact, equals(json['contact']));
      expect(event.imageUrl, equals(json['image_url']));
    });

    test(
        'fromJson akan menimbulkan kesalahan jika fields yang diperlukan tidak ada',
        () {
      // Arrange
      final invalidJson = {
        'name': 'undefined',
        'description': 'undefined',
        'date': 'undefined', // Invalid empty field
        'location': 'undefined', // Invalid empty field
        'time': null, // Invalid null field
        'contact': 'undefined', // Invalid empty field
        // 'image_url' is missing
      };

      // Act & Assert
      expect(() => Event.fromJson(invalidJson), throwsA(isA<TypeError>()));
    });
  });
}
