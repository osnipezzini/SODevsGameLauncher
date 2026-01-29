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

  group('ThemedSelect Tests', () {
    testWidgets('CT01 - Should display selected label', (tester) async {
      final options = [
        const SelectOption(label: 'Option A', value: 1),
        const SelectOption(label: 'Option B', value: 2),
      ];

      await tester.pumpWidget(
        buildTestableWidget(
          ThemedSelect<int>(value: 1, options: options, onChanged: (_) {}),
        ),
      );

      expect(find.text('Option A'), findsOneWidget);
    });

    testWidgets('CT02 - Selecting option triggers onChanged', (tester) async {
      int? selectedValue;
      final options = [
        const SelectOption(label: 'Option A', value: 1),
        const SelectOption(label: 'Option B', value: 2),
      ];

      await tester.pumpWidget(
        buildTestableWidget(
          ThemedSelect<int>(
            value: 1,
            options: options,
            onChanged: (v) => selectedValue = v,
          ),
        ),
      );

      await tester.tap(find.text('Option A'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Option B').last);
      await tester.pumpAndSettle();

      expect(selectedValue, 2);
    });
  });

  group('ThemedSwitch Tests', () {
    testWidgets('CT01 - Tapping toggle triggers onChanged', (tester) async {
      bool value = false;
      await tester.pumpWidget(
        buildTestableWidget(
          ThemedSwitch(value: value, onChanged: (v) => value = v),
        ),
      );

      await tester.tap(find.byType(Switch));
      expect(value, true);
    });

    testWidgets('CT02 - Display label', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          ThemedSwitch(value: true, label: 'Enable', onChanged: (_) {}),
        ),
      );

      expect(find.text('ENABLE'), findsOneWidget);
    });
  });
}
