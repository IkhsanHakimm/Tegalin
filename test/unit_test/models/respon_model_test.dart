import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/model/response_model.dart'; // Ganti dengan path sebenarnya ke file kelas ResponseModel

void main() {
  group('ResponseModel', () {
    test('Konstruktor harus menginisialisasi properti dengan benar', () {
      // Arrange
      const status = 'success';
      const message = 'Request berhasil';
      final data = {'key': 'value'};
      final errors = null;

      // Act
      final response = ResponseModel(
        status: status,
        message: message,
        data: data,
        errors: errors,
      );

      // Assert
      expect(response.status, equals(status));
      expect(response.message, equals(message));
      expect(response.data, equals(data));
      expect(response.errors, equals(errors));
    });

    test('fromJson harus membuat objek ResponseModel dari JSON Map', () {
      // Arrange
      final json = {
        'status': 'success',
        'message': 'Request berhasil',
        'data': {'key': 'value'},
        'errors': null,
      };

      // Act
      final response = ResponseModel.fromJson(json);

      // Assert
      expect(response.status, equals(json['status']));
      expect(response.message, equals(json['message']));
      expect(response.data, equals(json['data']));
      expect(response.errors, equals(json['errors']));
    });

    test(
        'fromJson akan menimbulkan kesalahan jika fields yang diperlukan tidak ada',
        () {
      // Arrange
      final invalidJson = {
        // 'status' is missing
        'message': 'Request gagal',
        'data': null,
        'errors': {'errorCode': 400},
      };

      // Act & Assert
      expect(
          () => ResponseModel.fromJson(invalidJson), throwsA(isA<TypeError>()));
    });
  });
}
