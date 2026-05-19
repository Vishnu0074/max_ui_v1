import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:max_ui_v1/max_ui_v1.dart';

void main() {
  group('MaxUIDropdownField Tests', () {
    testWidgets('shows loading state when isLoading and items empty',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MaxUIDropdownField(
              label: 'City',
              hint: 'Loading cities...',
              value: null,
              items: [],
              isLoading: true,
              onChanged: _noop,
            ),
          ),
        ),
      );

      expect(find.text('Loading cities...'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('calls onChanged when item selected',
        (WidgetTester tester) async {
      String? selected;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MaxUIDropdownField(
              label: 'Option',
              hint: 'Pick one',
              value: null,
              items: const ['A', 'B'],
              onChanged: (v) => selected = v,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(DropdownButton<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('B').last);
      await tester.pumpAndSettle();

      expect(selected, 'B');
    });
  });
}

void _noop(String? _) {}
