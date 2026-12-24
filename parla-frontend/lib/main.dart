import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'app_services.dart';
import 'features/auth/auth_repository.dart';
import 'features/onboarding/onboarding_controller.dart';
import 'features/onboarding/onboarding_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    AppServices(
      onboarding: OnboardingController(),
      auth: FakeAuthRepository(),
      storage: OnboardingStorage(prefs),
      child: const ParlaApp(),
    ),
  );
}
