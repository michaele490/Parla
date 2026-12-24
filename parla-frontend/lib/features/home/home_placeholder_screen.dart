import 'package:material_ui/material_ui.dart';

import '../../app_services.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/parla_button.dart';
import '../../core/widgets/parla_logo.dart';
import '../onboarding/screens/welcome_screen.dart';

/// Temporary landing page after onboarding. Replaced by the real roadmap/home screen later.
/// Includes a dev-only button to restart onboarding while we build.
class HomePlaceholderScreen extends StatelessWidget {
  const HomePlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final services = AppServices.of(context);
    final storage = services.storage;
    final motivations = storage.savedMotivations.map((m) => m.label).join(', ');
    final goal = storage.savedDailyGoal;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints:
                const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(
                    child: ParlaLogo(
                      width: 96,
                      bubbleColor: AppColors.primary,
                      barColor: AppColors.surface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    "You're all set!",
                    textAlign: TextAlign.center,
                    style: AppText.displayLgMobile,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'The learning roadmap comes next. Your answers so far:',
                    textAlign: TextAlign.center,
                    style: AppText.bodyLg,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    'Goals: ${motivations.isEmpty ? '-' : motivations}',
                    textAlign: TextAlign.center,
                    style: AppText.bodyMd,
                  ),
                  Text(
                    'Daily goal: ${goal == null ? '-' : '${goal.minutes} min'}',
                    textAlign: TextAlign.center,
                    style: AppText.bodyMd,
                  ),
                  const SizedBox(height: AppSpacing.section),
                  ParlaButton(
                    label: 'Restart onboarding (dev)',
                    variant: ParlaButtonVariant.outlined,
                    onPressed: () async {
                      await storage.clear();
                      services.onboarding.reset();
                      if (!context.mounted) return;
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute<void>(
                          builder: (_) => const WelcomeScreen(),
                        ),
                        (route) => false,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
