import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/pages/card/recomendation_card.dart';

void main() {
  testWidgets('RecommendationCard ditampilkan dengan benar dan menangani onTap',
      (WidgetTester tester) async {
    // Data dummy untuk pengujian
    const testImageUrl =
        'assets/images/test_image.jpeg'; // Dummy path untuk test
    const testStoreName = 'Test Store';
    bool wasTapped = false;

    // Build widget
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: RecommendationCard(
            imageUrl: testImageUrl,
            storeName: testStoreName,
            onTap: () {
              wasTapped = true;
            },
          ),
        ),
      ),
    );

    // Verifikasi bahwa nama toko ditampilkan
    expect(find.text(testStoreName), findsOneWidget);

    // Verifikasi bahwa gambar ditampilkan
    expect(find.byType(Image), findsOneWidget);

    // Simulasi interaksi GestureDetector (onTap)
    await tester.tap(find.byType(GestureDetector));
    await tester.pumpAndSettle();

    // Verifikasi bahwa onTap dipanggil
    expect(wasTapped, isTrue);
  });
}
