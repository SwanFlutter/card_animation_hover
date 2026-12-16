// Basic smoke test for the example app.

import 'package:example/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders the demo cards with every hover style', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('Card Animation Hover'), findsOneWidget);
    expect(find.text('DEFAULT'), findsOneWidget);
    expect(find.text('SCALE'), findsOneWidget);
    expect(find.text('GLOW'), findsOneWidget);
    expect(find.text('SHOP'), findsOneWidget);
    expect(find.text('SHINE'), findsOneWidget);
  });
}
