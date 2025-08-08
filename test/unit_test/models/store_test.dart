import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/model/store.dart'; // Ganti dengan path sebenarnya ke file kelas Art

void main() {
  group('Model Store', () {
    test('Konstruktor harus menginisialisasi properti dengan benar', () {
      // Arrange
      const name = 'Soto Tauco Sedap Malam';
      const category = 'Soto Tauco';
      const open = "08:30";
      const close = "22:30";
      const location = "Wirantakan, Talang, Kabupaten Tegal";
      const price = "20000";
      const contact = "+628199323";
      const imageUrl =
          'http://localhost:5000/events/images/soto_sedap_malam.jpg';

      // Act
      final event = Store(
        name: name,
        category: category,
        open: open,
        close: close,
        location: location,
        price: price,
        contact: contact,
        imageUrl: imageUrl,
      );

      // Assert
      expect(event.name, equals(name));
      expect(event.category, equals(category));
      expect(event.location, equals(location));
      expect(event.open, equals(open));
      expect(event.close, equals(close));
      expect(event.contact, equals(contact));
      expect(event.imageUrl, equals(imageUrl));
    });

    test('fromJson harus membuat objek Event dari JSON Map', () {
      // Arrange
      final json = {
        'name': 'Soto Tauco Sedap Malam',
        'category': 'Soto Tauco',
        'open': '08:30',
        'close': '22:30',
        'location': 'Wirantakan, Talang, Kabupaten Tegal',
        'price': '20000',
        'contact': '+628199323',
        'image_url': 'http://localhost:5000/events/images/semedo.jpg',
      };

      // Act
      final temple = Store.fromJson(json);

      // Assert
      expect(temple.name, equals(json['name']));
      expect(temple.category, equals(json['category']));
      expect(temple.open, equals(json['open']));
      expect(temple.close, equals(json['close']));
      expect(temple.location, equals(json['location']));
      expect(temple.price, equals(json['price']));
      expect(temple.contact, equals(json['contact']));
      expect(temple.imageUrl, equals(json['image_url']));
    });

    test(
        'fromJson akan menimbulkan kesalahan jika fields yang diperlukan tidak ada',
        () {
      // Arrange
      final invalidJson = {
        'name': 'undefined',
        'category': 'undefined',
        'open': null, // Invalid null field
        'close': null, // Invalid null field
        'contact': 'undefined', // Invalid empty field
        'location': 'undefined', // Invalid empty field
        'price': null, // Invalid empty field
        // 'image_url' is missing
      };

      // Act & Assert
      expect(() => Store.fromJson(invalidJson), throwsA(isA<TypeError>()));
    });
  });
}
