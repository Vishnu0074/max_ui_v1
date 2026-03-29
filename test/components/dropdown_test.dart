import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:max_ui_v1/max_ui_v1.dart';

void main() {
  group('MaxUIDropdown Tests', () {
    testWidgets('MaxUIDropdown displays hint when no value selected',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MaxUIDropdown<String>(
              items: const ['Option 1', 'Option 2', 'Option 3'],
              onChanged: (_) {},
              hint: 'Select an option',
            ),
          ),
        ),
      );

      expect(find.text('Select an option'), findsOneWidget);
    });

    testWidgets('MaxUIDropdown calls onChanged when item selected',
        (WidgetTester tester) async {
      String? selectedValue;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MaxUIDropdown<String>(
              items: const ['Option 1', 'Option 2', 'Option 3'],
              onChanged: (value) {
                selectedValue = value;
              },
              hint: 'Select an option',
            ),
          ),
        ),
      );

      // Open dropdown
      await tester.tap(find.byType(MaxUIDropdown<String>));
      await tester.pumpAndSettle();

      // Select first option
      await tester.tap(find.text('Option 1').last);
      await tester.pumpAndSettle();

      expect(selectedValue, 'Option 1');
    });

    testWidgets('MaxUIDropdown disabled state',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MaxUIDropdown<String>(
              items: const ['Option 1', 'Option 2'],
              onChanged: (_) {},
              enabled: false,
              hint: 'Disabled dropdown',
            ),
          ),
        ),
      );

      expect(find.text('Disabled dropdown'), findsOneWidget);
    });

    testWidgets('MaxUIDropdown with custom border',
        (WidgetTester tester) async {
      const borderColor = Color(0xFFFF0000);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MaxUIDropdown<String>(
              items: const ['Option 1', 'Option 2'],
              onChanged: (_) {},
              borderColor: borderColor,
              showBorder: true,
            ),
          ),
        ),
      );

      expect(find.byType(MaxUIDropdown<String>), findsOneWidget);
    });
  });
}
