import 'package:flutter/material.dart';
import '../shared_frontend.dart';

class AxisMappingCard extends StatelessWidget {
  final String label;
  final String? name;
  final String? placeholder;
  final double liveValue;
  final String? mappedKey;
  final String? mappedButton;
  final VoidCallback onEdit;
  final ValueChanged<String> onNameChanged;

  // Calibration fields
  final double? min;
  final double? max;
  final double? smoothing;
  final bool? invert;
  final double? btnLow;
  final double? btnHigh;
  final bool showCalibration;

  final ValueChanged<double>? onMinChanged;
  final ValueChanged<double>? onMaxChanged;
  final ValueChanged<double>? onSmoothingChanged;
  final ValueChanged<bool>? onInvertChanged;
  final ValueChanged<double>? onBtnLowChanged;
  final ValueChanged<double>? onBtnHighChanged;

  final String? helpAxisMin;
  final String? helpAxisMax;
  final String? helpSmoothing;
  final String? helpInvert;
  final String? helpBtnLow;
  final String? helpBtnHigh;
  final String? labelMin;
  final String? labelMax;
  final String? labelSmoothing;
  final String? labelInvert;
  final String? labelBtnLow;
  final String? labelBtnHigh;

  const AxisMappingCard({
    super.key,
    required this.label,
    this.name,
    this.placeholder,
    required this.liveValue,
    this.mappedKey,
    this.mappedButton,
    required this.onEdit,
    required this.onNameChanged,
    this.min,
    this.max,
    this.smoothing,
    this.invert,
    this.btnLow,
    this.btnHigh,
    this.showCalibration = false,
    this.onMinChanged,
    this.onMaxChanged,
    this.onSmoothingChanged,
    this.onInvertChanged,
    this.onBtnLowChanged,
    this.onBtnHighChanged,
    this.helpAxisMin,
    this.helpAxisMax,
    this.helpSmoothing,
    this.helpInvert,
    this.helpBtnLow,
    this.helpBtnHigh,
    this.labelMin,
    this.labelMax,
    this.labelSmoothing,
    this.labelInvert,
    this.labelBtnLow,
    this.labelBtnHigh,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fonts = context.fonts;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label.toUpperCase(),
                      style: fonts.labelSmall?.copyWith(
                        color: colors.textDim,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      height: 32,
                      child: TextField(
                        controller: TextEditingController(text: name)
                          ..selection = TextSelection.fromPosition(
                            TextPosition(offset: (name ?? "").length),
                          ),
                        onChanged: onNameChanged,
                        style: TextStyle(
                          color: colors.accent,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: InputDecoration(
                          hintText: placeholder,
                          hintStyle: TextStyle(
                            color: colors.textDim.withValues(alpha: 0.5),
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  if (mappedKey != null && mappedKey!.isNotEmpty)
                    ThemedBadge(
                      label: mappedKey!,
                      color: colors.accent.withValues(alpha: 0.1),
                    ),
                  if (mappedButton != null && mappedButton!.isNotEmpty) ...[
                    const SizedBox(width: 4),
                    ThemedBadge(
                      label: "BTN $mappedButton",
                      color: Colors.green.withValues(alpha: 0.1),
                      textColor: Colors.green,
                    ),
                  ],
                  const SizedBox(width: 12),
                  TextButton.icon(
                    onPressed: onEdit,
                    icon: const Icon(Icons.settings, size: 16),
                    label: const Text("EDIT"),
                    style: TextButton.styleFrom(
                      foregroundColor: colors.textMain,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      side: BorderSide(color: colors.border),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          AxisMonitor(value: liveValue, showValue: false),
          if (showCalibration) ...[
            const SizedBox(height: 16),
            const Divider(height: 1, color: Colors.white10),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 2.5,
              children: [
                ThemedSlider(
                  label: labelMin ?? "MIN",
                  tooltip: helpAxisMin,
                  value: min ?? 0,
                  max: 65535,
                  onChanged: (val) => onMinChanged?.call(val),
                ),
                ThemedSlider(
                  label: labelMax ?? "MAX",
                  tooltip: helpAxisMax,
                  value: max ?? 65535,
                  max: 65535,
                  onChanged: (val) => onMaxChanged?.call(val),
                ),
                ThemedSlider(
                  label: labelSmoothing ?? "SMOOTHING",
                  tooltip: helpSmoothing,
                  value: smoothing ?? 0,
                  suffix: "%",
                  onChanged: (val) => onSmoothingChanged?.call(val),
                ),
                ThemedSwitch(
                  label: labelInvert ?? "INVERT",
                  tooltip: helpInvert,
                  value: invert ?? false,
                  onChanged: (val) => onInvertChanged?.call(val),
                ),
                ThemedSlider(
                  label: labelBtnLow ?? "BTN LOW",
                  tooltip: helpBtnLow,
                  value: btnLow ?? 0,
                  suffix: "%",
                  onChanged: (val) => onBtnLowChanged?.call(val),
                ),
                ThemedSlider(
                  label: labelBtnHigh ?? "BTN HIGH",
                  tooltip: helpBtnHigh,
                  value: btnHigh ?? 100,
                  suffix: "%",
                  onChanged: (val) => onBtnHighChanged?.call(val),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
