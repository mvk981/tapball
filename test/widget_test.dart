import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:tapball/main.dart';

void main() {
  testWidgets('Tapball app renders', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    expect(find.text('Tapball'), findsOneWidget);
    expect(find.text('Difficulty'), findsOneWidget);
  });
}
