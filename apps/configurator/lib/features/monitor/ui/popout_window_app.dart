import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../../../shared/state/settings_state.dart';
import '../../../l10n/app_localizations.dart';
import 'monitor_popout_page.dart';

class PopoutWindowApp extends StatelessWidget {
  final String windowId;
  final Map<String, dynamic> arguments;

  const PopoutWindowApp({
    super.key,
    required this.windowId,
    required this.arguments,
  });

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsState>();
    final color = Color(
      int.parse(settings.accentColor.replaceFirst('#', '0xFF')),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.create(
        accentColor: color,
        fontFamily: settings.fontFamily,
      ),
      locale: settings.locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: MonitorPopoutPage(arguments: {...arguments, 'windowId': windowId}),
    );
  }
}
