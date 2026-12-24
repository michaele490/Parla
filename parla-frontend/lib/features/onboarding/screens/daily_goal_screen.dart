import 'package:material_ui/material_ui.dart';

import '../../../app_services.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/onboarding_scaffold.dart';
import '../../../core/widgets/parla_button.dart';
import '../../../core/widgets/selection_card.dart';
import '../models/daily_goal.dart';
import '../onboarding_controller.dart';
import 'signup_screen.dart';

/// Step 2: daily learning goal (single-select).
class DailyGoalScreen extends StatelessWidget {
  const DailyGoalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppServices.of(context).onboarding;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return OnboardingScaffold(
          step: 2,
          totalSteps: kOnboardingSteps,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const OnboardingTitleBlock(
                eyebrow: 'Daily Commitment',
                title: "What's your daily learning goal?",
                subtitle:
                    'Short daily speaking sessions build lasting fluency faster.',
              ),
              const SizedBox(height: AppSpacing.lg),
              for (final goal in DailyGoal.values) ...[
                _GoalCard(
                  goal: goal,
                  selected: controller.dailyGoal == goal,
                  onTap: () => controller.selectDailyGoal(goal),
                ),
                if (goal != DailyGoal.values.last)
                  const SizedBox(height: AppSpacing.md),
              ],
            ],
          ),
          footer: ParlaButton(
            label: 'Continue',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SignupScreen()),
            ),
          ),
        );
      },
    );
  }
}

class _GoalCard extends StatelessWidget {
  const _GoalCard({
    required this.goal,
    required this.selected,
    required this.onTap,
  });

  final DailyGoal goal;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SelectionCard(
      selected: selected,
      onTap: onTap,
      child: Row(
        children: [
          IconTile(icon: goal.icon, selected: selected),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${goal.minutes} minutes / day', style: AppText.titleMd),
                Text(goal.description, style: AppText.bodyMd),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: goal.badgeBackground,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              goal.badge,
              style: AppText.labelSm.copyWith(color: goal.badgeForeground),
            ),
          ),
        ],
      ),
    );
  }
}
