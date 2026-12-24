import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// A tappable card with the design's selected / unselected styling.
class SelectionCard extends StatelessWidget {
  const SelectionCard({
    super.key,
    required this.selected,
    required this.onTap,
    required this.child,
    this.multiSelect = false,
  });

  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  /// Affects only screen-reader semantics (checkbox group vs. radio group).
  final bool multiSelect;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.xl),
      side: BorderSide(
        color: selected ? AppColors.primary : AppColors.outlineVariant,
        width: selected ? 2 : 1,
      ),
    );

    return Semantics(
      checked: selected,
      inMutuallyExclusiveGroup: !multiSelect,
      child: Material(
        color: AppColors.surface,
        elevation: selected ? 1 : 0,
        shadowColor: AppColors.shadow,
        shape: shape,
        child: InkWell(
          customBorder: shape,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// The 44px rounded icon tile used inside selection cards.
class IconTile extends StatelessWidget {
  const IconTile({super.key, required this.icon, required this.selected});

  final IconData icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: selected ? AppColors.primaryTint : AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Icon(icon, size: 24, color: AppColors.primary),
    );
  }
}
