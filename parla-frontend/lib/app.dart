import 'package:material_ui/material_ui.dart';

import 'app_services.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_placeholder_screen.dart';
import 'features/onboarding/screens/welcome_screen.dart';

class ParlaApp extends StatelessWidget {
  const ParlaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final onboardingDone = AppServices.of(context).storage.isCompleted;

    return MaterialApp(
      title: 'Parla',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: onboardingDone
          ? const HomePlaceholderScreen()
          : const WelcomeScreen(),
    );
  }
}
