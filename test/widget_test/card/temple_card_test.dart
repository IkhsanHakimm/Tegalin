import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/pages/card/temple_card.dart';

void main() {
  testWidgets('TempleCard ditampilkan dengan benar dan menangani onTap',
      (WidgetTester tester) async {
    // Data dummy untuk pengujian
    const testName = 'Test Temple';
    const testDescription = 'This is a description of the temple.';
    const testImagePath =
        'assets/images/test_image.jpeg'; // Dummy path untuk test
    const testLocation = 'Test Location';
    const testOpen = '08:00 AM';
    const testClose = '06:00 PM';
    bool wasTapped = false;

    // Build widget
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TempleCard(
            name: testName,
            description: testDescription,
            imagePath: testImagePath,
            location: testLocation,
            open: testOpen,
            close: testClose,
            onTap: () {
              wasTapped = true;
            },
          ),
        ),
      ),
    );

    // Verifikasi bahwa widget menampilkan nama, lokasi, dan jam operasional
    expect(find.text(testName), findsOneWidget);
    expect(find.text('$testOpen - $testClose'), findsOneWidget);
    expect(find.text('contact'), findsOneWidget);
    expect(find.text('details'), findsOneWidget);

    // Verifikasi bahwa gambar ditampilkan
    expect(find.byType(Image),
        findsNothing); // Karena gambar berada di DecorationImage

    // Simulasi interaksi GestureDetector (onTap)
    await tester.tap(find.byType(GestureDetector));
    await tester.pumpAndSettle();

    expect(wasTapped, isTrue);
  });
}
