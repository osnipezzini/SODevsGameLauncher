import 'package:flutter/material.dart';
import '../shared_frontend.dart';

class AxisMappingCard extends StatefulWidget {
  final int index;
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
  final bool? showCalibration; // Made optional to follow Vue logic

  final ValueChanged<double>? onMinChanged;
  final ValueChanged<double>? onMaxChanged;
  final ValueChanged<double>? onSmoothingChanged;
  final ValueChanged<bool>? onInvertChanged;
  final ValueChanged<double>? onBtnLowChanged;
  final ValueChanged<double>? onBtnHighChanged;

  // Translated labels/help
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
  final String? helpText;

  const AxisMappingCard({
    super.key,
    required this.index,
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
    this.showCalibration,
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
    this.helpText,
  });

  @override
  State<AxisMappingCard> createState() => _AxisMappingCardState();
}

class _AxisMappingCardState extends State<AxisMappingCard> {
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.name);
  }

  @override
  void didUpdateWidget(AxisMappingCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.name != oldWidget.name && _nameController.text != widget.name) {
      _nameController.text = widget.name ?? "";
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  bool get _shouldShowCalibration {
    if (widget.showCalibration != null) return widget.showCalibration!;
    return widget.index < 3;
  }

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
                      widget.label.toUpperCase(),
                      style: fonts.labelSmall?.copyWith(
                        color: colors.textDim,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      height: 32,
                      child: TextField(
                        controller: _nameController,
                        onChanged: widget.onNameChanged,
                        style: TextStyle(
                          color: colors.accent,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: InputDecoration(
                          hintText: widget.placeholder,
                          hintStyle: TextStyle(
                            color: colors.textDim.withValues(alpha: 0.5),
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: colors.accent,
                              width: 1,
                            ),
                          ),
                          enabledBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.transparent,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  if (widget.mappedKey != null && widget.mappedKey!.isNotEmpty)
                    ThemedBadge(
                      label: widget.mappedKey!,
                      color: colors.accent.withValues(alpha: 0.1),
                    ),
                  if (widget.mappedButton != null &&
                      widget.mappedButton!.isNotEmpty) ...[
                    const SizedBox(width: 4),
                    ThemedBadge(
                      label: widget.mappedButton!.startsWith('BTN')
                          ? widget.mappedButton!
                          : "BTN ${widget.mappedButton}",
                      color: Colors.green.withValues(alpha: 0.1),
                      textColor: Colors.green,
                    ),
                  ],
                  const SizedBox(width: 12),
                  TextButton.icon(
                    onPressed: widget.onEdit,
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
          AxisMonitor(value: widget.liveValue, showValue: false),
          if (_shouldShowCalibration) ...[
            const SizedBox(height: 16),
            const Divider(height: 1, color: Colors.white10),
            const SizedBox(height: 16),
            LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth > 400 ? 2 : 1;
                return GridView.count(
                  crossAxisCount: crossAxisCount,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: crossAxisCount == 2 ? 3.0 : 5,
                  children: [
                    ThemedSlider(
                      label: widget.labelMin ?? "MIN",
                      tooltip: widget.helpAxisMin,
                      value: widget.min ?? 0,
                      max: 65535,
                      onChanged: (val) => widget.onMinChanged?.call(val),
                    ),
                    ThemedSlider(
                      label: widget.labelMax ?? "MAX",
                      tooltip: widget.helpAxisMax,
                      value: widget.max ?? 65535,
                      max: 65535,
                      onChanged: (val) => widget.onMaxChanged?.call(val),
                    ),
                    ThemedSlider(
                      label: widget.labelSmoothing ?? "SMOOTHING",
                      tooltip: widget.helpSmoothing,
                      value: widget.smoothing ?? 0,
                      suffix: "%",
                      onChanged: (val) => widget.onSmoothingChanged?.call(val),
                    ),
                    ThemedSwitch(
                      label: widget.labelInvert ?? "INVERT",
                      tooltip: widget.helpInvert,
                      value: widget.invert ?? false,
                      onChanged: (val) => widget.onInvertChanged?.call(val),
                    ),
                    ThemedSlider(
                      label: widget.labelBtnLow ?? "BTN LOW",
                      tooltip: widget.helpBtnLow,
                      value: widget.btnLow ?? 0,
                      suffix: "%",
                      onChanged: (val) => widget.onBtnLowChanged?.call(val),
                    ),
                    ThemedSlider(
                      label: widget.labelBtnHigh ?? "BTN HIGH",
                      tooltip: widget.helpBtnHigh,
                      value: widget.btnHigh ?? 100,
                      suffix: "%",
                      onChanged: (val) => widget.onBtnHighChanged?.call(val),
                    ),
                  ],
                );
              },
            ),
          ] else if (widget.helpText != null) ...[
            const SizedBox(height: 12),
            const Divider(height: 1, color: Colors.white10),
            Padding(
              padding: const EdgeInsets.only(top: 12.0),
              child: Text(
                widget.helpText!,
                textAlign: TextAlign.center,
                style: fonts.bodySmall?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: colors.textDim,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
