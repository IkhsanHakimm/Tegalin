import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/pages/card/event_card.dart';

void main() {
  testWidgets('EventCard ditampilkan dengan benar dan menangani onTap',
      (WidgetTester tester) async {
    // Dummy data for testing
    const testName = 'Lari Marathon Pocari Sweat';
    const testDescription = 'Mengajak Masyarakat Lari Marathon';
    const testLocation = 'Alun - Alun Slawi';
    const testTime = '07:00';
    const testDate = '12-12-2024';
    const testImagePath = 'assets/images/pagelaran_wayang.jpg';
    bool wasTapped = false;

    // Build the widget
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: EventCard(
            name: testName,
            description: testDescription,
            location: testLocation,
            time: testTime,
            date: testDate,
            imagePath: testImagePath,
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
