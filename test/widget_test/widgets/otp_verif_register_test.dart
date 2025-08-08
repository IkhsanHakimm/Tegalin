import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:mockito/mockito.dart';
import 'package:capstone/pages/auth/otp_verif_register.dart';
import '../../unit_test/services/auth_service_test.mocks.dart';

void main() {
  late MockAuthService mockAuthService;

  // Siapkan mock sebelum setiap tes
  setUp(() {
    mockAuthService = MockAuthService();
  });

  group('OtpVerifRegisterPage Widget Tests', () {
    testWidgets('Should display OTP input fields and resend button',
        (WidgetTester tester) async {
      // Build the widget
      await tester.pumpWidget(
        MaterialApp(
          home: OtpVerifRegisterPage(email: 'test@example.com'),
        ),
      );

      // Verify that the email instruction is displayed
      expect(
          find.text(
              'Masukkan otp register yang telah di terima pada email test@example.com'),
          findsOneWidget);

      // Verify that there are 6 OTP input fields
      expect(find.byType(TextFormField), findsNWidgets(6));

      // Verify that the resend button is displayed
      expect(find.textContaining('kirim ulang'), findsOneWidget);
    });

    testWidgets('Should call resendRegisterOtp when resend button is tapped',
        (WidgetTester tester) async {
      // Mock the resendRegisterOtp method
      when(mockAuthService.resendRegisterOtp(any)).thenAnswer(
          (_) async => {'status': true, 'message': 'OTP resent successfully'});

      // Build the widget
      await tester.pumpWidget(
        MaterialApp(
          home: OtpVerifRegisterPage(email: 'test@example.com'),
        ),
      );

      // Tap the resend button
      final resendButton = find.textContaining('kirim ulang');
      await tester.tap(resendButton);
      await tester.pump();

      // Verify that resendRegisterOtp was called
      verify(mockAuthService.resendRegisterOtp('test@example.com')).called(1);
    });

    testWidgets('Should display error when OTP fields are empty',
        (WidgetTester tester) async {
      // Build the widget
      await tester.pumpWidget(
        MaterialApp(
          home: OtpVerifRegisterPage(email: 'test@example.com'),
        ),
      );

      // Tap the verify button without entering OTP
      final verifyButton = find.text('verifikasi OTP');
      await tester.tap(verifyButton);
      await tester.pump();

      // Verify that error messages are displayed for all fields
      expect(find.text('wajib di isi'), findsNWidgets(6));
    });

    testWidgets('Should verify OTP when all fields are filled',
        (WidgetTester tester) async {
      // Mock the verifyRegistrationOTP method
      when(mockAuthService.verifyRegistrationOTP(any, any)).thenAnswer(
          (_) async =>
              {'status': true, 'message': 'OTP verified successfully'});

      // Build the widget
      await tester.pumpWidget(
        MaterialApp(
          home: OtpVerifRegisterPage(email: 'test@example.com'),
        ),
      );

      // Enter OTP in all fields
      final otpFields = find.byType(TextFormField);
      const otpCode = ['1', '2', '3', '4', '5', '6'];
      for (int i = 0; i < otpCode.length; i++) {
        await tester.enterText(otpFields.at(i), otpCode[i]);
      }

      // Tap the verify button
      final verifyButton = find.text('verifikasi OTP');
      await tester.tap(verifyButton);
      await tester.pump();

      // Verify that verifyRegistrationOTP was called
      verify(mockAuthService.verifyRegistrationOTP(
              'test@example.com', '123456'))
          .called(1);
    });
  });
}
