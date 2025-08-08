import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:capstone/pages/card/upcoming_event_card.dart';

void main() {
  testWidgets('UpcomingEventCard ditampilkan dengan benar dan menangani onTap',
      (WidgetTester tester) async {
    // Arrange
    const name = 'Test Event';
    const imagePath = 'assets/images/test_image.jpeg'; // Pastikan file ini ada
    const location = 'Test Location';
    const time = '12:00 PM';
    const date = '1 Jan 2025';
    var onTapCalled = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: UpcomingEventCard(
            name: name,
            imagePath: imagePath,
            location: location,
            time: time,
            date: date,
            onTap: () {
              onTapCalled = true;
            },
          ),
        ),
      ),
    );

    // Act & Assert
    // Verify texts
    expect(find.text(name), findsOneWidget);
    expect(find.text(date), findsOneWidget);
    expect(find.text(time), findsOneWidget);

    // Verify icon existence
    expect(find.byType(SvgPicture), findsWidgets);

    // Simulate tap
    await tester.tap(find.byType(GestureDetector));
    await tester.pumpAndSettle();
    expect(onTapCalled, true);

    // Decoration verification (optional)
    final containerFinder = find.byType(Container).first;
    final containerWidget = tester.widget<Container>(containerFinder);
    final decoration = containerWidget.decoration as BoxDecoration?;
    expect(decoration, isNotNull);
  });
}
