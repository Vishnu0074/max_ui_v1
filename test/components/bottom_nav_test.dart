import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:max_ui_v1/max_ui_v1.dart';

void main() {
  group('MaxUIBottomNavBar Tests', () {
    testWidgets('displays destination labels', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: MaxUIBottomNavBar(
              currentIndex: 0,
              onTap: (_) {},
              destinations: const [
                MaxUIBottomNavDestination(
                  icon: Icons.home_outlined,
                  label: 'Home',
                ),
                MaxUIBottomNavDestination(
                  icon: Icons.person_outline,
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
    });

    testWidgets('calls onTap with index', (WidgetTester tester) async {
      int? tapped;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            bottomNavigationBar: MaxUIBottomNavBar(
              currentIndex: 0,
              onTap: (i) => tapped = i,
              destinations: const [
                MaxUIBottomNavDestination(
                  icon: Icons.home_outlined,
                  label: 'Home',
                ),
                MaxUIBottomNavDestination(
                  icon: Icons.add,
                  label: 'Add',
                ),
              ],
            ),
          ),
        ),
      );

      await tester.tap(find.text('Add'));
      expect(tapped, 1);
    });
  });
}
