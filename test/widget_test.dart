import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:max_ui_v1/max_ui_v1.dart';

void main() {
  testWidgets('MaxUITextField renders label and hint', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MaxUITextField(label: 'Name', hint: 'Enter name'),
        ),
      ),
    );

    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Enter name'), findsOneWidget);
  });
}
