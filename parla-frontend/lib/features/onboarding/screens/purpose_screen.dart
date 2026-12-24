import 'package:material_ui/material_ui.dart';

import '../../../app_services.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/onboarding_scaffold.dart';
import '../../../core/widgets/parla_button.dart';
import '../../../core/widgets/selection_card.dart';
import '../models/motivation.dart';
import '../onboarding_controller.dart';
import 'daily_goal_screen.dart';

/// Step 1: why are you learning Italian? (multi-select)
class PurposeScreen extends StatelessWidget {
  const PurposeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppServices.of(context).onboarding;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        const items = Motivation.values;
        final rows = <Widget>[];
        for (var i = 0; i < items.length; i += 2) {
          rows.add(
            Padding(
              padding: EdgeInsets.only(top: i == 0 ? 0 : AppSpacing.md),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: _PurposeCard(motivation: items[i])),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: i + 1 < items.length
                          ? _PurposeCard(motivation: items[i + 1])
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return OnboardingScaffold(
          step: 1,
          totalSteps: kOnboardingSteps,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const OnboardingTitleBlock(
                eyebrow: 'Your Motivation',
                title: 'Why are you learning Italian?',
                subtitle:
                    "Pick everything that applies so we prioritize the phrases you'll use first.",
              ),
              const SizedBox(height: AppSpacing.lg),
              ...rows,
            ],
          ),
          footer: ParlaButton(
            label: 'Continue',
            onPressed: controller.canContinueFromPurpose
                ? () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const DailyGoalScreen(),
                      ),
                    )
                : null,
          ),
        );
      },
    );
  }
}

class _PurposeCard extends StatelessWidget {
  const _PurposeCard({required this.motivation});

  final Motivation motivation;

  @override
  Widget build(BuildContext context) {
    final controller = AppServices.of(context).onboarding;
    final selected = controller.isSelected(motivation);

    return SelectionCard(
      selected: selected,
      multiSelect: true,
      onTap: () => controller.toggleMotivation(motivation),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTile(icon: motivation.icon, selected: selected),
          const SizedBox(height: AppSpacing.sm),
          Text(motivation.label, style: AppText.titleMd),
        ],
      ),
    );
  }
}
