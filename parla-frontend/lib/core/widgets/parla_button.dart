import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text.dart';

enum ParlaButtonVariant {
  /// Solid brand blue.
  primary,

  /// White button for use on the blue welcome screen.
  inverted,

  /// Near-black button (Apple sign-in).
  dark,

  /// White with a hairline border (Google sign-in).
  outlined,
}

/// Full-width pill button. Pass `onPressed: null` to disable it,
/// or `isLoading: true` to show a spinner while keeping the brand colours.
class ParlaButton extends StatelessWidget {
  const ParlaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = ParlaButtonVariant.primary,
    this.leading,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final ParlaButtonVariant variant;
  final Widget? leading;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (variant) {
      ParlaButtonVariant.primary => (AppColors.primary, AppColors.onPrimary),
      ParlaButtonVariant.inverted => (AppColors.surface, AppColors.primary),
      ParlaButtonVariant.dark => (AppColors.onSurface, AppColors.surface),
      ParlaButtonVariant.outlined => (AppColors.surface, AppColors.onSurface),
    };
    final enabled = onPressed != null && !isLoading;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: enabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          disabledBackgroundColor:
              isLoading ? background : AppColors.surfaceContainer,
          disabledForegroundColor: isLoading ? foreground : AppColors.outline,
          elevation: variant == ParlaButtonVariant.outlined ? 0 : 1,
          shadowColor: AppColors.shadow,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: 14,
          ),
          shape: StadiumBorder(
            side: variant == ParlaButtonVariant.outlined
                ? const BorderSide(color: AppColors.outlineVariant)
                : BorderSide.none,
          ),
          textStyle: AppText.labelLg,
        ),
        child: isLoading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: foreground,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (leading != null) ...[
                    leading!,
                    const SizedBox(width: AppSpacing.sm),
                  ],
                  Flexible(
                    child: Text(label, overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
      ),
    );
  }
}
