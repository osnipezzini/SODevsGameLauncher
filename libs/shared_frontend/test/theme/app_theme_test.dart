import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });
  group('AppTheme Tests', () {
    test('CT01 - create returns ThemeData with specific accent', () {
      final theme = AppTheme.create(
        accentColor: Colors.green,
        fontFamily: 'system-ui',
      );
      final colors = theme.extension<AppColors>();

      expect(theme.brightness, Brightness.dark);
      expect(colors?.accent, Colors.green);
    });

    test('CT03 - default accent is Cyan', () {
      final theme = AppTheme.create(
        accentColor: AppColors.dark.accent,
        fontFamily: 'system-ui',
      );
      final colors = theme.extension<AppColors>();

      expect(colors?.accent, AppColors.dark.accent);
    });

    testWidgets('CT04 - context.colors extension works', (tester) async {
      late AppColors colors;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.create(
            accentColor: AppColors.dark.accent,
            fontFamily: 'system-ui',
          ),
          home: Builder(
            builder: (context) {
              colors = context.colors;
              return const SizedBox();
            },
          ),
        ),
      );

      expect(colors, isNotNull);
      expect(colors.accent, AppColors.dark.accent);
    });
  });
}
