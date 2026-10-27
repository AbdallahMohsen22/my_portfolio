import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens.
///
/// Shape rule used across the site: interactive controls (buttons, chips,
/// filters) are full pills, surfaces (cards, dialogs) use [AppRadius.card],
/// form inputs use [AppRadius.input].
abstract class AppColors {
  static const Color bg = Color(0xFF0A0C0F);
  static const Color surface = Color(0xFF111418);
  static const Color surfaceHi = Color(0xFF171B21);
  static const Color line = Color(0x17FFFFFF);
  static const Color lineStrong = Color(0x29FFFFFF);

  static const Color text = Color(0xFFECEEF1);
  static const Color muted = Color(0xFF9AA3AE);
  static const Color faint = Color(0xFF66707B);

  static const Color accent = Color(0xFF3DDC97);
  static const Color accentInk = Color(0xFF04261A);
  static const Color error = Color(0xFFFF7A7A);
}

abstract class AppRadius {
  static const double card = 20;
  static const double input = 14;
}

abstract class Breakpoints {
  static const double mobile = 700;
  static const double desktop = 1024;
  static const double maxContent = 1200;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < mobile;
  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktop;
}

abstract class AppText {
  static TextStyle get display => GoogleFonts.outfit(
        fontWeight: FontWeight.w600,
        color: AppColors.text,
        letterSpacing: -1.5,
        height: 1.05,
      );

  static TextStyle get body => GoogleFonts.outfit(
        color: AppColors.muted,
        fontSize: 17,
        height: 1.65,
      );

  static TextStyle get label => GoogleFonts.jetBrainsMono(
        color: AppColors.accent,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.4,
      );
}

ThemeData buildAppTheme() {
  final base = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      onPrimary: AppColors.accentInk,
      surface: AppColors.surface,
      onSurface: AppColors.text,
      error: AppColors.error,
    ),
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
    focusColor: AppColors.accent.withValues(alpha: 0.12),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: AppColors.accent,
      selectionColor: AppColors.accent.withValues(alpha: 0.3),
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: AppColors.surfaceHi,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.line),
      ),
      textStyle: const TextStyle(color: AppColors.text, fontSize: 12),
    ),
  );
  return base.copyWith(
    textTheme: GoogleFonts.outfitTextTheme(base.textTheme).apply(
      bodyColor: AppColors.text,
      displayColor: AppColors.text,
    ),
  );
}
