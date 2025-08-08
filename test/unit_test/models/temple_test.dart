import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/model/temple.dart'; // Ganti dengan path sebenarnya ke file kelas Art

void main() {
  group('Model Temple', () {
    test('Konstruktor harus menginisialisasi properti dengan benar', () {
      // Arrange
      const name = 'Museum Semedo';
      const description =
          'Museum Semedo didirikan untuk melestarikan tinggalan kehidupan manusia purba, mempublikasikan hasil penelitian, serta memberikan edukasi kepada masyarakat mengenai nilai penting Semedo sebagai salah satu situs arkeologi dan situs manusia purba terkemuka.';
      const location =
          "Semedo, Kec. Kedungbanteng, Kabupaten Tegal, Jawa Tengah 52472i";
      const open = "08:30";
      const close = "15:30";
      const contact = "+628199323";
      const imageUrl = 'http://localhost:5000/events/images/semedo.jpg';

      // Act
      final event = Temple(
        name: name,
        description: description,
        location: location,
        open: open,
        close: close,
        contact: contact,
        imageUrl: imageUrl,
      );

      // Assert
      expect(event.name, equals(name));
      expect(event.description, equals(description));
      expect(event.location, equals(location));
      expect(event.open, equals(open));
      expect(event.close, equals(close));
      expect(event.contact, equals(contact));
      expect(event.imageUrl, equals(imageUrl));
    });

    test('fromJson harus membuat objek Event dari JSON Map', () {
      // Arrange
      final json = {
        'name': 'Museum Semedo',
        'description':
            'Museum Semedo didirikan untuk melestarikan tinggalan kehidupan manusia purba, mempublikasikan hasil penelitian, serta memberikan edukasi kepada masyarakat mengenai nilai penting Semedo sebagai salah satu situs arkeologi dan situs manusia purba terkemuka.',
        'location':
            'Semedo, Kec. Kedungbanteng, Kabupaten Tegal, Jawa Tengah 52472',
        'open': '08:30',
        'close': '15:30',
        'contact': '+628199323',
        'image_url': 'http://localhost:5000/events/images/semedo.jpg',
      };

      // Act
      final temple = Temple.fromJson(json);

      // Assert
      expect(temple.name, equals(json['name']));
      expect(temple.description, equals(json['description']));
      expect(temple.location, equals(json['location']));
      expect(temple.open, equals(json['open']));
      expect(temple.close, equals(json['close']));
      expect(temple.contact, equals(json['contact']));
      expect(temple.imageUrl, equals(json['image_url']));
    });

    test(
        'fromJson akan menimbulkan kesalahan jika fields yang diperlukan tidak ada',
        () {
      // Arrange
      final invalidJson = {
        'name': 'undefined',
        'description': 'undefined',
        'location': 'undefined', // Invalid empty field
        'contact': 'undefined', // Invalid empty field
        // 'image_url' is missing
      };

      // Act & Assert
      expect(() => Temple.fromJson(invalidJson), throwsA(isA<TypeError>()));
    });
  });
}
