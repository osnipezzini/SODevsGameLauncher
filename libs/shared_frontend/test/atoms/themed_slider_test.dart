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

  group('ThemedSlider Tests', () {
    testWidgets('CT01 - Dragging slider triggers onChanged', (tester) async {
      double value = 50;
      await tester.pumpWidget(
        buildTestableWidget(
          ThemedSlider(value: value, onChanged: (v) => value = v),
        ),
      );

      // Drag from middle to end
      await tester.drag(find.byType(CustomPaint).last, const Offset(200, 0));
      await tester.pump();

      expect(value, greaterThan(50));
    });

    testWidgets('CT03 - Manual typing updates value', (tester) async {
      double value = 50;
      await tester.pumpWidget(
        buildTestableWidget(
          ThemedSlider(value: value, onChanged: (v) => value = v),
        ),
      );

      await tester.enterText(find.byType(TextField), '75');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      expect(value, 75.0);
    });

    testWidgets('CT04 - Value clamping on manual input', (tester) async {
      double value = 50;
      await tester.pumpWidget(
        buildTestableWidget(
          ThemedSlider(
            value: value,
            min: 0,
            max: 100,
            onChanged: (v) => value = v,
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), '150');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      expect(value, 100.0);
    });

    testWidgets('CT06 - Display labels', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          ThemedSlider(
            label: 'Volume',
            suffix: 'dB',
            value: 10,
            onChanged: (v) {},
          ),
        ),
      );

      expect(find.text('VOLUME'), findsOneWidget);
      expect(find.text('dB'), findsOneWidget);
    });
    testWidgets('CT07 - Stepping logic', (tester) async {
      double value = 50;
      await tester.pumpWidget(
        buildTestableWidget(
          ThemedSlider(
            value: value,
            min: 0,
            max: 100,
            step: 10,
            onChanged: (v) => value = v,
          ),
        ),
      );

      // Tap at roughly 25% (offset from center of 800 width, so 200)
      // center is 400. 25% of 800 is 200.
      await tester.tapAt(const Offset(200, 300));
      await tester.pump();

      // 25% of 100 is 25. Stepped by 10 should be 20 or 30.
      expect(value % 10, 0);
    });
  });
}
