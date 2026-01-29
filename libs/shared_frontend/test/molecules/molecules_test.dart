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

  group('Molecules Tests', () {
    testWidgets('ConfigSection CT01 & CT02 - Display title and children', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(
          ConfigSection(
            title: 'General Settings',
            children: [const Text('Child 1'), const Text('Child 2')],
          ),
        ),
      );

      expect(find.text('GENERAL SETTINGS'), findsOneWidget);
      expect(find.text('Child 1'), findsOneWidget);
      expect(find.text('Child 2'), findsOneWidget);

      final Container container = tester.widget(find.byType(Container).first);
      final BoxDecoration decoration = container.decoration as BoxDecoration;
      expect(decoration.borderRadius, BorderRadius.circular(16));
    });

    testWidgets('ThemedBadge CT01 - Display label and container', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const ThemedBadge(label: 'CONNECTED', color: Colors.blue),
        ),
      );

      expect(find.text('CONNECTED'), findsOneWidget);
      // Verify color indirectly or via decoration
      final Container container = tester.widget(find.byType(Container).first);
      final BoxDecoration decoration = container.decoration as BoxDecoration;
      expect(decoration.color, Colors.blue);
    });
  });
}
