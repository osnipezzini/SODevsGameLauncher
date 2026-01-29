import 'package:flutter/material.dart';
import 'package:configurator/l10n/app_localizations.dart';

class FactoryResetButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const FactoryResetButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.red,
        side: const BorderSide(color: Colors.red),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(l10n.toolsFactoryReset),
    );
  }
}
