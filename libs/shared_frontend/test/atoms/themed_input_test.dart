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

  group('ThemedInput Tests', () {
    testWidgets('CT01 - Typing triggers onChanged', (tester) async {
      String value = '';
      await tester.pumpWidget(
        buildTestableWidget(
          ThemedInput(value: value, onChanged: (v) => value = v),
        ),
      );

      await tester.enterText(find.byType(TextField), 'Test');
      expect(value, 'Test');
    });

    testWidgets('CT02 - External value updates sync controller', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(ThemedInput(value: 'A', onChanged: (v) {})),
      );

      expect(find.text('A'), findsOneWidget);

      await tester.pumpWidget(
        buildTestableWidget(ThemedInput(value: 'B', onChanged: (v) {})),
      );

      expect(find.text('B'), findsOneWidget);
    });

    testWidgets('CT04 - Numeric mode keyboard', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          ThemedInput(value: '10', isNumeric: true, onChanged: (v) {}),
        ),
      );

      final TextField textField = tester.widget(find.byType(TextField));
      expect(textField.keyboardType, TextInputType.number);
    });
  });
}
