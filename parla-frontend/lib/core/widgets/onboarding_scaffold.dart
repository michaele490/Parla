import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

/// Shared layout for the onboarding screens: back button + progress bar on top,
/// content vertically centred (and scrollable on small phones), footer pinned below.
class OnboardingScaffold extends StatelessWidget {
  const OnboardingScaffold({
    super.key,
    required this.step,
    required this.totalSteps,
    required this.body,
    required this.footer,
  });

  final int step;
  final int totalSteps;
  final Widget body;
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints:
                  const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.pageMargin,
                      AppSpacing.xl,
                      AppSpacing.pageMargin,
                      AppSpacing.md,
                    ),
                    child: _OnboardingHeader(step: step, totalSteps: totalSteps),
                  ),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, box) => SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.pageMargin,
                        ),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: box.maxHeight),
                          child: Center(
                            child: SizedBox(
                              width: double.infinity,
                              child: body,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.pageMargin,
                      AppSpacing.lg,
                      AppSpacing.pageMargin,
                      AppSpacing.xl,
                    ),
                    child: footer,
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

class _OnboardingHeader extends StatelessWidget {
  const _OnboardingHeader({required this.step, required this.totalSteps});

  final int step;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Semantics(
          button: true,
          label: 'Back',
          child: Material(
            color: AppColors.surfaceContainerLow,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => Navigator.of(context).maybePop(),
              child: const SizedBox(
                width: 40,
                height: 40,
                child: Icon(
                  Icons.arrow_back,
                  size: 20,
                  color: AppColors.onSurface,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Semantics(
            label: 'Onboarding step $step of $totalSteps',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: SizedBox(
                height: 10,
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(
                    begin: (step - 1) / totalSteps,
                    end: step / totalSteps,
                  ),
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) => Stack(
                    children: [
                      const Positioned.fill(
                        child: ColoredBox(color: AppColors.surfaceContainer),
                      ),
                      FractionallySizedBox(
                        widthFactor: value,
                        child: const ColoredBox(
                          color: AppColors.primary,
                          child: SizedBox.expand(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Text('$step/$totalSteps', style: AppText.monoMd),
      ],
    );
  }
}

/// Eyebrow label + big title + subtitle, as used at the top of every onboarding step.
class OnboardingTitleBlock extends StatelessWidget {
  const OnboardingTitleBlock({
    super.key,
    this.eyebrow,
    required this.title,
    required this.subtitle,
    this.centered = false,
  });

  final String? eyebrow;
  final String title;
  final String subtitle;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final align = centered ? TextAlign.center : TextAlign.start;
    return Column(
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        if (eyebrow != null) ...[
          Text(
            eyebrow!.toUpperCase(),
            style: AppText.labelSm.copyWith(
              color: AppColors.primary,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
        ],
        Text(title, textAlign: align, style: AppText.displayLgMobile),
        const SizedBox(height: AppSpacing.xs),
        Text(
          subtitle,
          textAlign: align,
          style: centered ? AppText.bodyLg : AppText.bodyMd,
        ),
      ],
    );
  }
}
