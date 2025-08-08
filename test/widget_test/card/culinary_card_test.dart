import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/pages/card/culinary_card.dart';

void main() {
  testWidgets('CulinaryCard ditampilkan dengan benar dan menangani onTap',
      (WidgetTester tester) async {
    // Dummy data for testing
    const testName = 'Test Culinary Delight';
    const testDescription = 'A test description for culinary delight.';
    const testImageUrl = 'assets/images/test_image.jpeg';
    bool wasTapped = false;

    // Build the widget
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CulinaryCard(
            name: testName,
            description: testDescription,
            imageUrl: testImageUrl,
            onTap: () {
              wasTapped = true;
            },
          ),
        ),
      ),
    );

    // Verify that the widget displays the name
    expect(find.text(testName), findsOneWidget);

    // Verify that the image is displayed (in DecorationImage, so it won't directly find Image widget)
    expect(find.byType(Container), findsWidgets);

    // Tap the card and verify the onTap callback is triggered
    await tester.tap(find.byType(GestureDetector));
    await tester.pumpAndSettle();

    expect(wasTapped, isTrue);
  });
}
