import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:max_ui_v1/max_ui_v1.dart';

void main() {
  group('MaxUIContainer Tests', () {
    testWidgets('MaxUIContainer renders with child',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MaxUIContainer(
              child: Text('Container Content'),
            ),
          ),
        ),
      );

      expect(find.text('Container Content'), findsOneWidget);
    });

    testWidgets('MaxUIContainer with custom background color',
        (WidgetTester tester) async {
      const Color testColor = Color(0xFFFF0000);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MaxUIContainer(
              backgroundColor: testColor,
              child: Text('Colored Container'),
            ),
          ),
        ),
      );

      final container = find.byType(Container).first;
      expect(container, findsOneWidget);
      expect(find.text('Colored Container'), findsOneWidget);
    });

    testWidgets('MaxUIContainer with tap callback',
        (WidgetTester tester) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MaxUIContainer(
              enableTap: true,
              onTap: () {
                tapped = true;
              },
              child: const Text('Tapable Container'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Tapable Container'));
      await tester.pumpAndSettle();

      expect(tapped, true);
    });

    testWidgets('MaxUICard displays content',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MaxUICard(
              child: Text('Card Content'),
            ),
          ),
        ),
      );

      expect(find.text('Card Content'), findsOneWidget);
    });

    testWidgets('MaxUIGradientContainer renders with gradient',
        (WidgetTester tester) async {
      const gradient = LinearGradient(
        colors: [Color(0xFFFF0000), Color(0xFF0000FF)],
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MaxUIGradientContainer(
              gradient: gradient,
              child: Text('Gradient Container'),
            ),
          ),
        ),
      );

      expect(find.text('Gradient Container'), findsOneWidget);
    });
  });
}
