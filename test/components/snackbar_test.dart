import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:max_ui_v1/max_ui_v1.dart';

void main() {
  group('MaxUISnackbar Tests', () {
    testWidgets('Success snackbar displays correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  MaxUISnackbar.success(
                    context: context,
                    message: 'Success!',
                  );
                },
                child: const Text('Show Success'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show Success'));
      await tester.pumpAndSettle();

      expect(find.text('Success!'), findsOneWidget);
    });

    testWidgets('Error snackbar displays correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  MaxUISnackbar.error(
                    context: context,
                    message: 'Error!',
                  );
                },
                child: const Text('Show Error'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show Error'));
      await tester.pumpAndSettle();

      expect(find.text('Error!'), findsOneWidget);
    });

    testWidgets('Snackbar custom duration', (WidgetTester tester) async {
      const duration = Duration(seconds: 10);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  MaxUISnackbar.show(
                    context: context,
                    message: 'Custom Duration',
                    duration: duration,
                  );
                },
                child: const Text('Show'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();

      expect(find.text('Custom Duration'), findsOneWidget);
    });

    testWidgets('Info snackbar displays correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  MaxUISnackbar.info(
                    context: context,
                    message: 'Info message',
                  );
                },
                child: const Text('Show Info'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show Info'));
      await tester.pumpAndSettle();

      expect(find.text('Info message'), findsOneWidget);
    });
  });
}
