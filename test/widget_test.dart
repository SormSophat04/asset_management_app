import 'package:flutter_test/flutter_test.dart';

import 'package:asset/main.dart';

void main() {
  testWidgets('App starts on splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Default flavor is production.
    expect(find.text('prod'), findsOneWidget);
  });
}
