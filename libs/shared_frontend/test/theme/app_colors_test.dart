import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_frontend/shared_frontend.dart';

void main() {
  group('AppColors Tests', () {
    test('CT01 - fromAccent creates derived colors with correct alpha', () {
      const accent = Colors.red;
      final colors = AppColors.fromAccent(accent);

      expect(colors.accent, accent);
      expect(colors.accentGlow, accent.withValues(alpha: 0.4));
      expect(colors.accentMuted, accent.withValues(alpha: 0.15));
      expect(colors.info, accent);
    });

    test('CT02 - copyWith preserves other values', () {
      final base = AppColors.dark;
      final modified = base.copyWith(danger: Colors.purple);

      expect(modified.danger, Colors.purple);
      expect(modified.bgMain, base.bgMain);
      expect(modified.accent, base.accent);
    });

    test('CT03 - lerp interpolates correctly', () {
      const start = AppColors.dark;
      final end = start.copyWith(accent: Colors.white);

      final middle = start.lerp(end, 0.5);

      expect(middle.accent, Color.lerp(start.accent, Colors.white, 0.5));
    });
  });
}
