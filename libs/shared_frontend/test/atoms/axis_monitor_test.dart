import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });
  Widget buildTestableWidget(Widget child) {
    return MaterialApp(
      theme: AppTheme.create(
        accentColor: AppColors.dark.accent,
        fontFamily: 'system-ui',
      ),
      home: Scaffold(body: child),
    );
  }

  group('AxisMonitor Tests', () {
    testWidgets('CT01 - Should calculate widthFactor correctly', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(const AxisMonitor(value: 50, min: 0, max: 100)),
      );

      final FractionallySizedBox sizedBox = tester.widget(
        find.byType(FractionallySizedBox),
      );
      expect(sizedBox.widthFactor, 0.5);
    });

    testWidgets('CT02 - Should clamp values', (tester) async {
      // Overflow
      await tester.pumpWidget(
        buildTestableWidget(const AxisMonitor(value: 200, min: 0, max: 100)),
      );
      var sizedBox = tester.widget<FractionallySizedBox>(
        find.byType(FractionallySizedBox),
      );
      expect(sizedBox.widthFactor, 1.0);

      // Underflow
      await tester.pumpWidget(
        buildTestableWidget(const AxisMonitor(value: -50, min: 0, max: 100)),
      );
      sizedBox = tester.widget<FractionallySizedBox>(
        find.byType(FractionallySizedBox),
      );
      expect(sizedBox.widthFactor, 0.0);
    });

    testWidgets('CT03 - Should show value with monospace font', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const AxisMonitor(value: 123, showValue: true, suffix: ' units'),
        ),
      );

      expect(find.text('123 units'), findsOneWidget);
      final Text text = tester.widget(find.text('123 units'));
      expect(text.style?.fontFamily, 'monospace');
    });
  });
}
