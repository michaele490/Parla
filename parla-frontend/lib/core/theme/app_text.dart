import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Typography tokens: Nunito for headings, Commissioner for body, Source Code Pro for numbers.
class AppText {
  AppText._();

  static TextStyle get wordmark => GoogleFonts.nunito(
        fontSize: 36,
        height: 1.15,
        letterSpacing: -0.9,
        fontWeight: FontWeight.w800,
        color: AppColors.onPrimary,
      );

  static TextStyle get displayLgMobile => GoogleFonts.nunito(
        fontSize: 28,
        height: 34 / 28,
        letterSpacing: -0.25,
        fontWeight: FontWeight.w800,
        color: AppColors.onSurface,
      );

  static TextStyle get headlineMd => GoogleFonts.nunito(
        fontSize: 20,
        height: 26 / 20,
        fontWeight: FontWeight.w700,
        color: AppColors.onSurface,
      );

  static TextStyle get titleMd => GoogleFonts.nunito(
        fontSize: 17,
        height: 22 / 17,
        fontWeight: FontWeight.w700,
        color: AppColors.onSurface,
      );

  static TextStyle get bodyLg => GoogleFonts.commissioner(
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w500,
        color: AppColors.onSurfaceVariant,
      );

  static TextStyle get bodyMd => GoogleFonts.commissioner(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        color: AppColors.onSurfaceVariant,
      );

  /// Button labels (the design sets these in Nunito).
  static TextStyle get labelLg => GoogleFonts.nunito(
        fontSize: 15,
        height: 20 / 15,
        letterSpacing: 0.1,
        fontWeight: FontWeight.w700,
      );

  static TextStyle get labelSm => GoogleFonts.commissioner(
        fontSize: 12,
        height: 16 / 12,
        letterSpacing: 0.2,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurfaceVariant,
      );

  static TextStyle get monoMd => GoogleFonts.sourceCodePro(
        fontSize: 14,
        height: 18 / 14,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurfaceVariant,
      );
}
