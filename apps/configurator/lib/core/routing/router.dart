import 'package:go_router/go_router.dart';
import '../../features/monitor/ui/monitor_page.dart';
import '../../features/effects/ui/effects_page.dart';
import '../../features/hardware/ui/hardware_page.dart';
import '../../features/protocol/ui/protocol_page.dart';
import '../../features/pins/ui/pins_page.dart';
import '../../features/buttons/ui/buttons_page.dart';
import '../../features/inputs/ui/inputs_page.dart';
import '../../features/license/ui/license_page.dart';
import '../../features/tools/ui/tools_page.dart';
import '../../features/logs/ui/logs_page.dart';
import '../../features/settings/ui/settings_page.dart';
import '../../features/monitor/ui/monitor_popout_page.dart';
import '../../shared/layouts/main_scaffold.dart';

final appRouter = GoRouter(
  initialLocation: '/monitor',
  routes: [
    GoRoute(path: '/', redirect: (_, _) => '/monitor'),
    ShellRoute(
      builder: (context, state, child) {
        return MainScaffold(currentPath: state.uri.path, child: child);
      },
      routes: [
        GoRoute(
          path: '/monitor',
          builder: (context, state) => const MonitorPage(),
        ),
        GoRoute(
          path: '/effects',
          builder: (context, state) => const EffectsPage(),
        ),
        GoRoute(
          path: '/hardware',
          builder: (context, state) => const HardwarePage(),
        ),
        GoRoute(
          path: '/protocol',
          builder: (context, state) => const ProtocolPage(),
        ),
        GoRoute(path: '/pins', builder: (context, state) => const PinsPage()),
        GoRoute(
          path: '/buttons',
          builder: (context, state) => const ButtonsPage(),
        ),
        GoRoute(
          path: '/inputs',
          builder: (context, state) => const InputsPage(),
        ),
        GoRoute(
          path: '/license',
          builder: (context, state) => const LicensePage(),
        ),
        GoRoute(path: '/tools', builder: (context, state) => const ToolsPage()),
        GoRoute(path: '/logs', builder: (context, state) => const LogsPage()),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsPage(),
        ),
      ],
    ),
    GoRoute(
      path: '/monitor-popout',
      builder: (context, state) => const MonitorPopoutPage(),
    ),
  ],
);
