import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/model/art.dart'; // Ganti dengan path sebenarnya ke file kelas Art

void main() {
  group('Model Art', () {
    test('Konstruktor harus menginisialisasi properti dengan benar', () {
      // Arrange
      const name = 'Painting';
      const description = 'A beautiful painting.';
      const history = 'This art was created in the 18th century.';
      const characteristic = 'Vivid colors and detailed patterns.';
      const imageUrl = 'https://example.com/image.jpg';

      // Act
      final art = Art(
        name: name,
        description: description,
        history: history,
        characteristic: characteristic,
        imageUrl: imageUrl,
      );

      // Assert
      expect(art.name, equals(name));
      expect(art.description, equals(description));
      expect(art.history, equals(history));
      expect(art.characteristic, equals(characteristic));
      expect(art.imageUrl, equals(imageUrl));
    });

    test('fromJson should create an Art object from a JSON map', () {
      // Arrange
      final json = {
        'name': 'Sculpture',
        'description': 'An elegant sculpture.',
        'history': 'Created by a famous artist in the 19th century.',
        'characteristic': 'Made of marble with intricate details.',
        'image_url': 'https://example.com/sculpture.jpg',
      };

      // Act
      final art = Art.fromJson(json);

      // Assert
      expect(art.name, equals(json['name']));
      expect(art.description, equals(json['description']));
      expect(art.history, equals(json['history']));
      expect(art.characteristic, equals(json['characteristic']));
      expect(art.imageUrl, equals(json['image_url']));
    });

    test('fromJson should throw an error if required fields are missing', () {
      // Arrange: JSON missing the 'history' field
      final invalidJson = {
        'name': 'Art Name',
        'description': 'Art Description',
        'characteristic': 'Art Characteristic',
        'image_url': 'https://example.com/image.jpg',
        // Missing 'history'
      };

      // Act & Assert
      expect(() => Art.fromJson(invalidJson), throwsA(isA<FormatException>()));
    });
  });
}
