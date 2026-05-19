import 'package:flutter_test/flutter_test.dart';
import 'package:max_ui_v1/main.dart';

void main() {
  testWidgets('demo app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Widget Tests'), findsOneWidget);
    expect(find.text('Max UI V1 - Component Tests'), findsOneWidget);
  });
}
