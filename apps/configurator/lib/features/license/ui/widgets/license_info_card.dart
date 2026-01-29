import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';

class LicenseInfoCard extends StatelessWidget {
  const LicenseInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;

    return Consumer<HardwareState>(
      builder: (context, hwState, child) {
        final status = hwState.status;
        final isLicensed = status.isRegistered;
        final deviceId =
            status.deviceId
                ?.map((e) => e.toRadixString(16).padLeft(2, '0'))
                .join('')
                .toUpperCase() ??
            "0000000000000000";
        final serialKey =
            status.serialKey
                ?.map((e) => e.toRadixString(16).padLeft(2, '0'))
                .join('')
                .toUpperCase() ??
            "0000000000000000";

        return ConfigSection(
          title: l10n.licenseInfo,
          children: [
            Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: isLicensed
                        ? Colors.green.withValues(alpha: 0.1)
                        : Colors.orange.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      isLicensed ? '✅' : '🔒',
                      style: const TextStyle(fontSize: 32),
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isLicensed ? l10n.statusActivated : l10n.statusTrial,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 12),
                      _buildCodeRow(
                        context,
                        l10n.licenseDeviceId,
                        deviceId,
                        colors,
                      ),
                      if (serialKey != "0000000000000000")
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: _buildCodeRow(
                            context,
                            l10n.licenseSerialKey,
                            serialKey,
                            colors,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildCodeRow(
    BuildContext context,
    String label,
    String code,
    AppColors colors,
  ) {
    return Row(
      children: [
        Text("$label: ", style: TextStyle(color: colors.textDim, fontSize: 12)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.black26,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.white10),
          ),
          child: SelectableText(
            // Changed to SelectableText for better UX
            code,
            style: TextStyle(
              fontFamily: 'JetBrains Mono',
              fontSize: 12,
              color: colors.accent,
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          icon: const Icon(Icons.copy, size: 16),
          onPressed: () {
            Clipboard.setData(ClipboardData(text: code));
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Copied to clipboard')),
            );
          },
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          color: colors.textDim,
        ),
      ],
    );
  }
}
