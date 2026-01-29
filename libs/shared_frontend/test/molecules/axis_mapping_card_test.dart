import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });
  Widget buildTestableWidget(Widget child, {Size size = const Size(800, 600)}) {
    return MaterialApp(
      theme: AppTheme.create(
        accentColor: AppColors.dark.accent,
        fontFamily: 'system-ui',
      ),
      home: Scaffold(
        body: Center(
          child: SizedBox(width: size.width, height: size.height, child: child),
        ),
      ),
    );
  }

  group('AxisMappingCard Tests', () {
    testWidgets(
      'CT01 - Should hide calibration when index >= 3 and showCalibration is null',
      (tester) async {
        await tester.pumpWidget(
          buildTestableWidget(
            AxisMappingCard(
              index: 3,
              label: 'GPIO 3',
              liveValue: 1000,
              onEdit: () {},
              onNameChanged: (_) {},
              helpText: 'Help information',
            ),
          ),
        );

        // GridView with sliders should not be present
        expect(find.byType(GridView), findsNothing);
        expect(find.text('Help information'), findsOneWidget);
      },
    );

    testWidgets('CT01 - Should show calibration when index < 3', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(
          AxisMappingCard(
            index: 0,
            label: 'RX',
            liveValue: 1000,
            onEdit: () {},
            onNameChanged: (_) {},
          ),
        ),
      );

      expect(find.byType(GridView), findsOneWidget);
      expect(find.text('MIN'), findsOneWidget);
      expect(find.text('MAX'), findsOneWidget);
    });

    testWidgets('CT02 - Should display badges correctly', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          AxisMappingCard(
            index: 0,
            label: 'RX',
            liveValue: 1000,
            mappedKey: 'X',
            mappedButton: '3',
            onEdit: () {},
            onNameChanged: (_) {},
          ),
        ),
      );

      expect(find.text('X'), findsOneWidget);
      expect(find.text('BTN 3'), findsOneWidget);
    });

    testWidgets('CT03 - Should maintain TextField state on rebuilds', (
      tester,
    ) async {
      String name = 'Initial Name';

      await tester.pumpWidget(
        buildTestableWidget(
          AxisMappingCard(
            index: 0,
            label: 'RX',
            name: name,
            liveValue: 1000,
            onEdit: () {},
            onNameChanged: (val) => name = val,
          ),
        ),
      );

      // Edit the text
      await tester.enterText(find.byType(TextField).first, 'New Axis Name');
      await tester.pump();

      // Trigger rebuild with new liveValue
      await tester.pumpWidget(
        buildTestableWidget(
          AxisMappingCard(
            index: 0,
            label: 'RX',
            name: 'New Axis Name', // New state passed from parent
            liveValue: 2000, // Telemetry update
            onEdit: () {},
            onNameChanged: (val) => name = val,
          ),
        ),
      );

      expect(find.text('New Axis Name'), findsOneWidget);
      // Ensure it didn't revert or lose the controller state
      final TextField textField = tester.widget(find.byType(TextField).first);
      expect(textField.controller?.text, 'New Axis Name');
    });

    testWidgets('CT04 - Should trigger onEdit callback', (tester) async {
      bool editTriggered = false;
      await tester.pumpWidget(
        buildTestableWidget(
          AxisMappingCard(
            index: 0,
            label: 'RX',
            liveValue: 1000,
            onEdit: () => editTriggered = true,
            onNameChanged: (_) {},
          ),
        ),
      );

      await tester.tap(find.text('EDIT'));
      expect(editTriggered, true);
    });

    testWidgets(
      'CT05 - Responsive Layout - Should use 2 columns on wide screens',
      (tester) async {
        await tester.pumpWidget(
          buildTestableWidget(
            AxisMappingCard(
              index: 0,
              label: 'RX',
              liveValue: 1000,
              onEdit: () {},
              onNameChanged: (_) {},
            ),
            size: const Size(800, 600),
          ),
        );

        final GridView gridView = tester.widget(find.byType(GridView));
        final SliverGridDelegateWithFixedCrossAxisCount delegate =
            gridView.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;

        expect(delegate.crossAxisCount, 2);
      },
    );

    testWidgets(
      'CT05 - Responsive Layout - Should use 1 column on narrow screens',
      (tester) async {
        await tester.pumpWidget(
          buildTestableWidget(
            AxisMappingCard(
              index: 0,
              label: 'RX',
              liveValue: 1000,
              onEdit: () {},
              onNameChanged: (_) {},
            ),
            size: const Size(300, 800),
          ),
        );

        final GridView gridView = tester.widget(find.byType(GridView));
        final SliverGridDelegateWithFixedCrossAxisCount delegate =
            gridView.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;

        expect(delegate.crossAxisCount, 1);
      },
    );
  });
}
