import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/enums/extension_mode.dart';

class ProtocolInfoCard extends StatelessWidget {
  const ProtocolInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final fonts = context.fonts;
    final hwState = context.watch<HardwareState>();
    final gpio = hwState.gpio;

    if (gpio == null) return const SizedBox.shrink();

    final mode = ExtensionMode.fromValue(gpio.extensionMode);

    return ConfigSection(
      title: "📘 ${_getModeTitle(mode, l10n)}",
      children: [
        _buildInfoSection(
          l10n.protocolDescTitle,
          _getModeDesc(mode, l10n),
          colors,
          fonts,
        ),
        const SizedBox(height: 16),
        _buildInfoSection(
          l10n.protocolCompatTitle,
          _getModeCompat(mode, l10n),
          colors,
          fonts,
        ),
        const SizedBox(height: 16),
        _buildInfoSection(
          "💡 ${l10n.protocolTipsTitle}",
          _getModeTips(mode, l10n),
          colors,
          fonts,
        ),
      ],
    );
  }

  String _getModeTitle(ExtensionMode mode, AppLocalizations l10n) {
    switch (mode) {
      case ExtensionMode.spiVPC:
        return l10n.modeSpiVPC;
      case ExtensionMode.none:
        return l10n.modeNone;
      default:
        return l10n.modeSpiCustom;
    }
  }

  String _getModeDesc(ExtensionMode mode, AppLocalizations l10n) {
    if (mode == ExtensionMode.spiVPC) return l10n.protocolDescVpc;
    return l10n.protocolDescNone;
  }

  String _getModeCompat(ExtensionMode mode, AppLocalizations l10n) {
    if (mode == ExtensionMode.spiVPC) return l10n.protocolCompatVpc;
    return l10n.protocolCompatNone;
  }

  String _getModeTips(ExtensionMode mode, AppLocalizations l10n) {
    if (mode == ExtensionMode.spiVPC) return l10n.protocolTipsVpc;
    return l10n.protocolTipsNone;
  }

  Widget _buildInfoSection(
    String title,
    String content,
    AppColors colors,
    TextTheme fonts,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title.toUpperCase(),
          style: fonts.labelSmall?.copyWith(
            color: colors.accent,
            letterSpacing: 0.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: colors.border.withValues(alpha: 0.5)),
          ),
          child: Text(
            content,
            style: fonts.bodyMedium?.copyWith(
              color: colors.textDim,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
