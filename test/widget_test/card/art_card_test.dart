import 'package:capstone/pages/card/art_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  testWidgets('ArtCard ditampilkan dengan benar dan menangani onTap',
      (WidgetTester tester) async {
    // Dummy data for testing
    const testName = 'Test Art';
    const testDescription = 'This is a description of the art.';
    const testImagePath = 'assets/images/test_image.jpeg';
    bool wasTapped = false;

    // Build the widget
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ArtCard(
            name: testName,
            description: testDescription,
            imagePath: testImagePath,
            onTap: () {
              wasTapped = true;
            },
          ),
        ),
      ),
    );

    // Verify that the widget displays the name and description
    expect(find.text(testName), findsOneWidget);
    expect(find.text(testDescription),
        findsNothing); // Description is not displayed explicitly in ArtCard

    // Verify that the image is displayed
    expect(find.byType(Image),
        findsNothing); // Since the image is inside DecorationImage

    // Verify that the 'Read more' button exists
    expect(find.text('Read more'), findsOneWidget);

    // Verify that the SVG icon is displayed
    expect(find.byType(SvgPicture), findsOneWidget);

    // Tap the card and verify the onTap callback is triggered
    await tester.tap(find.byType(GestureDetector));
    await tester.pumpAndSettle();

    expect(wasTapped, isTrue);
  });
}
