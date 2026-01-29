import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color bgMain;
  final Color bgSidebar;
  final Color bgCard;
  final Color bgGlass;

  final Color accent;
  final Color accentGlow;
  final Color accentMuted;
  final Color accentSecondary;

  final Color textMain;
  final Color textDim;

  final Color danger;
  final Color success;
  final Color warning;
  final Color info;

  final Color border;
  final Color borderBright;

  const AppColors({
    required this.bgMain,
    required this.bgSidebar,
    required this.bgCard,
    required this.bgGlass,
    required this.accent,
    required this.accentGlow,
    required this.accentMuted,
    required this.accentSecondary,
    required this.textMain,
    required this.textDim,
    required this.danger,
    required this.success,
    required this.warning,
    required this.info,
    required this.border,
    required this.borderBright,
  });

  // Dark Theme (Default)
  static const dark = AppColors(
    bgMain: Color(0xFF0A0A0C),
    bgSidebar: Color(0xFF121216),
    bgCard: Color(0xB319191E), // rgba(25, 25, 30, 0.7)
    bgGlass: Color(0xD919191E), // rgba(25, 25, 30, 0.85)
    accent: Color(0xFF00D4FF),
    accentGlow: Color(0x6600D4FF), // rgba(0, 212, 255, 0.4)
    accentMuted: Color(0x2600D4FF), // rgba(0, 212, 255, 0.15)
    accentSecondary: Color(0xFF0088FF),
    textMain: Color(0xFFF0F0F5),
    textDim: Color(0xFF8E8E9C),
    danger: Color(0xFFFF4757),
    success: Color(0xFF00FF88),
    warning: Color(0xFFFFA502),
    info: Color(0xFF00D4FF),
    border: Color(0x0DFFFFFF), // rgba(255, 255, 255, 0.05)
    borderBright: Color(0x1AFFFFFF), // rgba(255, 255, 255, 0.1)
  );

  factory AppColors.fromAccent(Color accent) {
    return dark.copyWith(
      accent: accent,
      accentGlow: accent.withValues(alpha: 0.4),
      accentMuted: accent.withValues(alpha: 0.15),
      info: accent,
    );
  }

  @override
  AppColors copyWith({
    Color? bgMain,
    Color? bgSidebar,
    Color? bgCard,
    Color? bgGlass,
    Color? accent,
    Color? accentGlow,
    Color? accentMuted,
    Color? accentSecondary,
    Color? textMain,
    Color? textDim,
    Color? danger,
    Color? success,
    Color? warning,
    Color? info,
    Color? border,
    Color? borderBright,
  }) {
    return AppColors(
      bgMain: bgMain ?? this.bgMain,
      bgSidebar: bgSidebar ?? this.bgSidebar,
      bgCard: bgCard ?? this.bgCard,
      bgGlass: bgGlass ?? this.bgGlass,
      accent: accent ?? this.accent,
      accentGlow: accentGlow ?? this.accentGlow,
      accentMuted: accentMuted ?? this.accentMuted,
      accentSecondary: accentSecondary ?? this.accentSecondary,
      textMain: textMain ?? this.textMain,
      textDim: textDim ?? this.textDim,
      danger: danger ?? this.danger,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      border: border ?? this.border,
      borderBright: borderBright ?? this.borderBright,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      bgMain: Color.lerp(bgMain, other.bgMain, t)!,
      bgSidebar: Color.lerp(bgSidebar, other.bgSidebar, t)!,
      bgCard: Color.lerp(bgCard, other.bgCard, t)!,
      bgGlass: Color.lerp(bgGlass, other.bgGlass, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentGlow: Color.lerp(accentGlow, other.accentGlow, t)!,
      accentMuted: Color.lerp(accentMuted, other.accentMuted, t)!,
      accentSecondary: Color.lerp(accentSecondary, other.accentSecondary, t)!,
      textMain: Color.lerp(textMain, other.textMain, t)!,
      textDim: Color.lerp(textDim, other.textDim, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      info: Color.lerp(info, other.info, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderBright: Color.lerp(borderBright, other.borderBright, t)!,
    );
  }
}
