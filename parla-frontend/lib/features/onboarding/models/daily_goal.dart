import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

/// Daily practice goal options shown during onboarding.
enum DailyGoal {
  casual(
    minutes: 5,
    description: 'Quick warm-up',
    badge: 'Casual',
    icon: Icons.timer,
    badgeBackground: AppColors.surfaceContainerLow,
    badgeForeground: AppColors.onSurfaceVariant,
  ),
  steady(
    minutes: 10,
    description: 'Build a daily habit',
    badge: 'Steady',
    icon: Icons.bolt,
    badgeBackground: AppColors.primaryTint,
    badgeForeground: AppColors.onPrimaryTint,
  ),
  intense(
    minutes: 20,
    description: 'Fast conversational progress',
    badge: 'Intense',
    icon: Icons.local_fire_department,
    badgeBackground: AppColors.warningContainer,
    badgeForeground: AppColors.onWarningContainer,
  ),
  immersive(
    minutes: 30,
    description: 'Full immersion pace',
    badge: 'Super',
    icon: Icons.rocket_launch,
    badgeBackground: AppColors.grammarContainer,
    badgeForeground: AppColors.onGrammarContainer,
  );

  const DailyGoal({
    required this.minutes,
    required this.description,
    required this.badge,
    required this.icon,
    required this.badgeBackground,
    required this.badgeForeground,
  });

  final int minutes;
  final String description;
  final String badge;
  final IconData icon;
  final Color badgeBackground;
  final Color badgeForeground;

  static DailyGoal? fromMinutes(int minutes) {
    for (final g in DailyGoal.values) {
      if (g.minutes == minutes) return g;
    }
    return null;
  }
}
