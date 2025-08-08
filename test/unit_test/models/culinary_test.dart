import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/model/culinary.dart'; // Ganti dengan path sebenarnya ke file kelas Art

void main() {
  group('Model Culinary', () {
    test('Konstruktor harus menginisialisasi properti dengan benar', () {
      // Arrange
      const name = 'Es Lontrong';
      const description =
          'Es Lontrong. Nama Lontrong ini ternyata diambil dari nama tempat berjualan kudapat ini yang berada di lorong gang. Meski tempatnya sempit, tak menyurutkan minat masyarakat untuk mencicipi kuliner tersebut. Bahkan Pengunjung rela antri untuk menikmati sege';
      const imageUrl =
          'http://localhost:5000/culinaries/images/es_lontrong.jpg';

      // Act
      final culinary = Culinary(
        name: name,
        description: description,
        imageUrl: imageUrl,
      );

      // Assert
      expect(culinary.name, equals(name));
      expect(culinary.description, equals(description));
      expect(culinary.imageUrl, equals(imageUrl));
    });

    test('fromJson should create an Art object from a JSON map', () {
      // Arrange
      final json = {
        'name': 'Es Lontrong',
        'description':
            'Es Lontrong. Nama Lontrong ini ternyata diambil dari nama tempat berjualan kudapat ini yang berada di lorong gang. Meski tempatnya sempit, tak menyurutkan minat masyarakat untuk mencicipi kuliner tersebut. Bahkan Pengunjung rela antri untuk menikmati sege',
        'image_url': 'http://localhost:5000/culinaries/images/es_lontrong.jpg',
      };

      // Act
      final culinary = Culinary.fromJson(json);

      // Assert
      expect(culinary.name, equals(json['name']));
      expect(culinary.description, equals(json['description']));
      expect(culinary.imageUrl, equals(json['image_url']));
    });

    test('fromJson should throw an error if required fields are missing', () {
      // Arrange
      final invalidJson = {
        'name': 'undefined',
        'description': 'undefined',
      }; // Missing 'image_url'

      // Act & Assert
      expect(() => Culinary.fromJson(invalidJson),
          throwsA(isA<FormatException>()));
    });
  });
}
