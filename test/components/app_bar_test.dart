import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:max_ui_v1/max_ui_v1.dart';

void main() {
  group('MaxUIAppBar Tests', () {
    testWidgets('MaxUIAppBar displays title correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            appBar: MaxUIAppBar(
              title: 'Test Title',
            ),
            body: const SizedBox.shrink(),
          ),
        ),
      );

      expect(find.text('Test Title'), findsOneWidget);
    });

    testWidgets('MaxUIAppBar with actions displays actions',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            appBar: MaxUIAppBar(
              title: 'Test Title',
              actions: [
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {},
                ),
              ],
            ),
            body: const SizedBox.shrink(),
          ),
        ),
      );

      expect(find.byIcon(Icons.search), findsOneWidget);
    });

    testWidgets('MaxUIAppBar with custom height',
        (WidgetTester tester) async {
      const double customHeight = 80.0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            appBar: MaxUIAppBar(
              title: 'Test Title',
              height: customHeight,
            ),
            body: const SizedBox.shrink(),
          ),
        ),
      );

      final appBar =
          find.byType(MaxUIAppBar).evaluate().first.widget as MaxUIAppBar;
      expect(appBar.preferredSize.height, customHeight);
    });

    testWidgets('MaxUIAppBar title callback works',
        (WidgetTester tester) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            appBar: MaxUIAppBar(
              title: 'Tapable Title',
              onTitleTap: () {
                tapped = true;
              },
            ),
            body: const SizedBox.shrink(),
          ),
        ),
      );

      await tester.tap(find.text('Tapable Title'));
      await tester.pumpAndSettle();

      expect(tapped, true);
    });
  });
}
