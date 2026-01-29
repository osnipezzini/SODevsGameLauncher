import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

export 'app_colors.dart';

class AppTheme {
  static ThemeData create({required Color accentColor, String? fontFamily}) {
    final colors = AppColors.fromAccent(accentColor);
    final baseFont = (fontFamily == 'system-ui')
        ? const TextStyle()
        : (fontFamily == 'JetBrains Mono')
        ? GoogleFonts.jetBrainsMono()
        : GoogleFonts.outfit();

    TextTheme buildTextTheme(TextTheme base, Color color) {
      return base.copyWith(
        displayLarge: baseFont.copyWith(
          fontSize: 57,
          fontWeight: FontWeight.bold,
          color: color,
        ),
        displayMedium: baseFont.copyWith(
          fontSize: 45,
          fontWeight: FontWeight.bold,
          color: color,
        ),
        displaySmall: baseFont.copyWith(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: color,
        ),
        headlineLarge: baseFont.copyWith(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: color,
        ),
        headlineMedium: baseFont.copyWith(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: color,
        ),
        headlineSmall: baseFont.copyWith(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: color,
        ),
        titleLarge: baseFont.copyWith(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: color,
        ),
        titleMedium: baseFont.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: color,
        ),
        titleSmall: baseFont.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: color,
        ),
        bodyLarge: baseFont.copyWith(fontSize: 16, color: color),
        bodyMedium: baseFont.copyWith(fontSize: 14, color: color),
        bodySmall: baseFont.copyWith(fontSize: 12, color: colors.textDim),
        labelLarge: baseFont.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: color,
        ),
        labelMedium: baseFont.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: colors.textDim,
        ),
        labelSmall: (fontFamily == 'system-ui')
            ? const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ).copyWith(color: colors.textDim)
            : GoogleFonts.jetBrainsMono(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: colors.textDim,
              ),
      );
    }

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: colors.bgMain,
      extensions: [colors],
      textTheme: buildTextTheme(ThemeData.dark().textTheme, colors.textMain),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors.accent;
          }
          return colors.bgSidebar;
        }),
        checkColor: WidgetStateProperty.all(Colors.black),
        side: BorderSide(color: colors.borderBright),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
    );
  }

  static ThemeData get dark => create(accentColor: AppColors.dark.accent);
}

extension AppThemeContext on BuildContext {
  AppColors get colors =>
      Theme.of(this).extension<AppColors>() ?? AppColors.dark;
  TextTheme get fonts => Theme.of(this).textTheme;
}
