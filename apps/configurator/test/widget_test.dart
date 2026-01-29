// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:configurator/features/monitor/ui/monitor_page.dart';
import 'package:configurator/app.dart';
import 'package:configurator/services/mock_hardware_service.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Provide the MockHardwareService and HardwareState
    final hardwareService = MockHardwareService();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => HardwareState(hardwareService)),
        ],
        child: const App(),
      ),
    );

    // Wait for router and initial async calls
    await tester.pumpAndSettle();

    // Verify that we are on the Monitor page by default
    expect(find.byType(MonitorPage), findsOneWidget);

    // We can also check for some text we know exists on the monitor page
    // Note: L10n might make this tricky if we don't account for it, but English is default?
    // Let's just check for the MonitorPage widget type for now.
  });
}
