import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/core/routing/router.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/shared/state/settings_state.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void initState() {
    super.initState();
    // Auto-connect on startup
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HardwareState>().connect();
    });
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsState>();
    final color = Color(
      int.parse(settings.accentColor.replaceFirst('#', '0xFF')),
    );

    return MaterialApp.router(
      title: 'FFBeast UI',
      theme: AppTheme.create(
        accentColor: color,
        fontFamily: settings.fontFamily,
      ),
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      locale: settings.locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
