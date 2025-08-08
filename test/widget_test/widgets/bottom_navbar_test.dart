import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:capstone/widgets/bottom_navbar.dart';

void main() {
  group('BottomNavBar Widget Test', () {
    testWidgets('renders BottomNavBar with all items',
        (WidgetTester tester) async {
      // Define initial index
      int currentIndex = 0;

      // Build the widget
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: BottomNavBar(
              currentIndex: currentIndex,
              onTap: (index) {},
            ),
          ),
        ),
      );

      // Verify all navigation items are present
      expect(find.byType(SvgPicture), findsNWidgets(5));
    });

    testWidgets('calls onTap callback when tapped',
        (WidgetTester tester) async {
      // Define test variables
      int currentIndex = 0;
      int tappedIndex = -1;

      // Build the widget
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: BottomNavBar(
              currentIndex: currentIndex,
              onTap: (index) {
                tappedIndex = index;
              },
            ),
          ),
        ),
      );

      // Simulate tapping on the second icon (index 1)
      await tester.tap(find.byKey(Key('selected-icon-1')));
      await tester.pumpAndSettle();

      // Verify the callback is called with the correct index
      expect(tappedIndex, 1);
    });

    testWidgets('updates icon based on currentIndex',
        (WidgetTester tester) async {
      // Define initial index
      int currentIndex = 1;

      // Build the widget
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: BottomNavBar(
              currentIndex: currentIndex,
              onTap: (index) {},
            ),
          ),
        ),
      );

      // Verify selected icon is filled and unselected icons are outlined
      final selectedIcon = find.byKey(Key('selected-icon-1'));
      final unselectedIcon = find.byKey(Key('unselected-icon-0'));

      expect(selectedIcon, findsOneWidget);
      expect(unselectedIcon, findsOneWidget);
    });
  });
}
