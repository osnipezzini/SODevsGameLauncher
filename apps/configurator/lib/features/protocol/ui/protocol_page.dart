import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class ProtocolPage extends StatelessWidget {
  const ProtocolPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final fonts = context.fonts;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Consumer<HardwareState>(
        builder: (context, hwState, child) {
          final gpio = hwState.gpio;
          if (gpio == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final modeOptions = [
            SelectOption(label: l10n.modeNone, value: 0),
            SelectOption(label: l10n.modeSpiCustom, value: 1),
            SelectOption(label: l10n.modeSpi3xCD4021, value: 2),
            SelectOption(label: l10n.modeSpi3xSN74HC165, value: 3),
            const SelectOption(label: "Spi TM style", value: 4),
            SelectOption(label: l10n.modeSpiVPC, value: 5),
          ];

          final spiModes = [
            const SelectOption(label: "Mode 0", value: 0),
            const SelectOption(label: "Mode 1", value: 1),
            const SelectOption(label: "Mode 2", value: 2),
            const SelectOption(label: "Mode 3", value: 3),
          ];

          final latchModes = [
            const SelectOption(label: "Latch UP", value: 0),
            const SelectOption(label: "Latch DOWN", value: 1),
          ];

          final isSpiVisible =
              gpio.extensionMode >= 1 && gpio.extensionMode <= 5;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  children: [
                    // Extension Mode
                    ConfigSection(
                      title: l10n.groupExtension,
                      width: 400,
                      children: [
                        ThemedSelect<int>(
                          label: l10n.settingsExtMode,
                          value: gpio.extensionMode,
                          options: modeOptions,
                          onChanged: (val) {
                            hwState.updateHardwareSetting(
                              HardwareSettingId.extensionMode.value,
                              val,
                            );
                          },
                        ),
                      ],
                    ),

                    // SPI Configuration
                    if (isSpiVisible)
                      ConfigSection(
                        title: l10n.groupSPI,
                        width: 824, // Spans two columns if possible
                        children: [
                          Wrap(
                            spacing: 16,
                            runSpacing: 16,
                            children: [
                              SizedBox(
                                width: 380,
                                child: ThemedSelect<int>(
                                  label: l10n.settingsSpiMode,
                                  value: gpio.spiMode,
                                  options: spiModes,
                                  onChanged: (val) {
                                    hwState.updateHardwareSetting(
                                      HardwareSettingId.spiMode.value,
                                      val,
                                    );
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 380,
                                child: ThemedSelect<int>(
                                  label: l10n.settingsSpiLatch,
                                  value: gpio.spiLatchMode,
                                  options: latchModes,
                                  onChanged: (val) {
                                    hwState.updateHardwareSetting(
                                      HardwareSettingId.spiLatchMode.value,
                                      val,
                                    );
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 380,
                                child: ThemedSlider(
                                  label: l10n.settingsSpiLatchDelay,
                                  value: gpio.spiLatchDelay.toDouble(),
                                  suffix: "µs",
                                  onChangeEnd: (val) {
                                    hwState.updateHardwareSetting(
                                      HardwareSettingId.spiLatchDelay.value,
                                      val.toInt(),
                                    );
                                  },
                                  onChanged: (val) {},
                                ),
                              ),
                              SizedBox(
                                width: 380,
                                child: ThemedSlider(
                                  label: l10n.settingsSpiPulse,
                                  value: gpio.spiClkPulseLength.toDouble(),
                                  suffix: "µs",
                                  onChangeEnd: (val) {
                                    hwState.updateHardwareSetting(
                                      HardwareSettingId.spiClkPulseLength.value,
                                      val.toInt(),
                                    );
                                  },
                                  onChanged: (val) {},
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: 24),

                // Documentation Box
                ConfigSection(
                  title: "📘 ${_getModeTitle(gpio.extensionMode, l10n)}",
                  children: [
                    _buildInfoSection(
                      l10n.protocolDescTitle,
                      _getModeDesc(gpio.extensionMode, l10n),
                      colors,
                      fonts,
                    ),
                    const SizedBox(height: 16),
                    _buildInfoSection(
                      l10n.protocolCompatTitle,
                      _getModeCompat(gpio.extensionMode, l10n),
                      colors,
                      fonts,
                    ),
                    const SizedBox(height: 16),
                    _buildInfoSection(
                      "💡 ${l10n.protocolTipsTitle}",
                      _getModeTips(gpio.extensionMode, l10n),
                      colors,
                      fonts,
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _getModeTitle(int mode, AppLocalizations l10n) {
    switch (mode) {
      case 5:
        return l10n.modeSpiVPC;
      case 0:
        return l10n.modeNone;
      default:
        return l10n.modeSpiCustom;
    }
  }

  String _getModeDesc(int mode, AppLocalizations l10n) {
    if (mode == 5) return l10n.protocolDescVpc;
    return l10n.protocolDescNone;
  }

  String _getModeCompat(int mode, AppLocalizations l10n) {
    if (mode == 5) return l10n.protocolCompatVpc;
    return "Compatible with standard direct inputs.";
  }

  String _getModeTips(int mode, AppLocalizations l10n) {
    if (mode == 5) return l10n.protocolTipsVpc;
    return "Use high quality shielded cables for better performance.";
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
