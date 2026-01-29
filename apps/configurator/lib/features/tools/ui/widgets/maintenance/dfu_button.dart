import 'package:flutter/material.dart';
import 'package:configurator/l10n/app_localizations.dart';

class DfuButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const DfuButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.orange,
        side: const BorderSide(color: Colors.orange),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(l10n.toolsEnterDfu),
    );
  }
}
