import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:parla/features/onboarding/screens/welcome_screen.dart';
import 'package:parla/main.dart' as app;

void main() {
  testWidgets('a new user starts on the welcome screen', (tester) async {
    SharedPreferences.setMockInitialValues({});

    await app.main();
    await tester.pump();

    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
