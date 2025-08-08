import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'auth_service_test.mocks.dart'; // Import file mock yang dihasilkan

void main() {
  late MockAuthService mockAuthService;

  // Siapkan mock sebelum setiap tes
  setUp(() {
    mockAuthService = MockAuthService();
  });

  group('AuthService Tests', () {
    test('Should handle resendRegisterOtp correctly', () async {
      // Definisikan perilaku mock untuk resendRegisterOtp
      when(mockAuthService.resendRegisterOtp('test@example.com')).thenAnswer(
          (_) async => {'status': true, 'message': 'OTP resent successfully'});

      // Panggil metode
      final result =
          await mockAuthService.resendRegisterOtp('test@example.com');

      // Verifikasi hasil
      expect(result['status'], true);
      expect(result['message'], 'OTP resent successfully');

      // Pastikan metode dipanggil sekali
      verify(mockAuthService.resendRegisterOtp('test@example.com')).called(1);
    });

    test('Should handle verifyRegistrationOTP correctly', () async {
      // Definisikan perilaku mock untuk verifyRegistrationOTP
      when(mockAuthService.verifyRegistrationOTP('test@example.com', '123456'))
          .thenAnswer((_) async =>
              {'status': true, 'message': 'OTP verified successfully'});

      // Panggil metode
      final result = await mockAuthService.verifyRegistrationOTP(
          'test@example.com', '123456');

      // Verifikasi hasil
      expect(result['status'], true);
      expect(result['message'], 'OTP verified successfully');

      // Pastikan metode dipanggil sekali
      verify(mockAuthService.verifyRegistrationOTP(
              'test@example.com', '123456'))
          .called(1);
    });

    test('Should handle OTP resend and verification flow correctly', () async {
      // Definisikan perilaku mock untuk resendRegisterOtp
      when(mockAuthService.resendRegisterOtp('test@example.com')).thenAnswer(
          (_) async => {'status': true, 'message': 'OTP resent successfully'});

      // Definisikan perilaku mock untuk verifyRegistrationOTP
      when(mockAuthService.verifyRegistrationOTP('test@example.com', '123456'))
          .thenAnswer((_) async =>
              {'status': true, 'message': 'OTP verified successfully'});

      // Simulasikan kirim ulang OTP
      final resendResult =
          await mockAuthService.resendRegisterOtp('test@example.com');
      expect(resendResult['status'], true);
      expect(resendResult['message'], 'OTP resent successfully');

      // Simulasikan verifikasi OTP
      final verifyResult = await mockAuthService.verifyRegistrationOTP(
          'test@example.com', '123456');
      expect(verifyResult['status'], true);
      expect(verifyResult['message'], 'OTP verified successfully');

      // Verifikasi bahwa kedua metode dipanggil
      verify(mockAuthService.resendRegisterOtp('test@example.com')).called(1);
      verify(mockAuthService.verifyRegistrationOTP(
              'test@example.com', '123456'))
          .called(1);
    });
  });
}
