import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:max_ui_v1/max_ui_v1.dart';

void main() {
  group('MaxUITextField Tests', () {
    testWidgets('displays label and hint', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MaxUITextField(
              label: 'Email',
              hint: 'Enter email',
            ),
          ),
        ),
      );

      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Enter email'), findsOneWidget);
    });

    testWidgets('calls onChanged when text changes',
        (WidgetTester tester) async {
      String? changed;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MaxUITextField(
              label: 'Name',
              hint: 'Your name',
              onChanged: (v) => changed = v,
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextFormField), 'Alice');
      expect(changed, 'Alice');
    });
  });
}
