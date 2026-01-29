import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ThemedSlider extends StatefulWidget {
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;
  final ValueChanged<double>?
  onChangeEnd; // For committing manual input or drag end
  final String? label;
  final String? tooltip;
  final bool showValue;
  final String? suffix;
  final double? step;

  const ThemedSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.onChangeEnd,
    this.min = 0.0,
    this.max = 100.0,
    this.label,
    this.tooltip,
    this.showValue = true,
    this.suffix,
    this.step,
  });

  @override
  State<ThemedSlider> createState() => _ThemedSliderState();
}

class _ThemedSliderState extends State<ThemedSlider> {
  late TextEditingController _controller;
  bool _isEditing = false;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _formatValue(widget.value));
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        _commitValue();
        setState(() => _isEditing = false);
      }
    });
  }

  @override
  void didUpdateWidget(ThemedSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isEditing && widget.value != oldWidget.value) {
      _controller.text = _formatValue(widget.value);
    }
  }

  String _formatValue(double v) {
    if (v == v.roundToDouble()) return v.toInt().toString();
    return v.toStringAsFixed(1);
  }

  void _commitValue() {
    final val = double.tryParse(_controller.text);
    if (val != null) {
      // Clamp logic
      final clamped = val.clamp(widget.min, widget.max);
      widget.onChanged(clamped);
      widget.onChangeEnd?.call(clamped);
      _controller.text = _formatValue(clamped);
    } else {
      _controller.text = _formatValue(widget.value);
    }
  }

  void _updateFromDrag(double dx, double maxWidth) {
    final ratio = (dx / maxWidth).clamp(0.0, 1.0);
    final range = widget.max - widget.min;
    final newValue = widget.min + (range * ratio);

    // Snap to integer if range is large, or provide finer grain?
    // Vue version is basically step=1 usually.
    // Let's round if step is 1, but we don't have step prop here yet.
    // Assuming integer steps for now based on typical usage, but keeping double for flexibility.

    double steppedValue = newValue;
    if (widget.step != null) {
      steppedValue = (newValue / widget.step!).roundToDouble() * widget.step!;
    } else if (range > 10) {
      steppedValue = newValue.roundToDouble();
    }

    if (steppedValue != widget.value) {
      widget.onChanged(steppedValue);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fonts = context.fonts;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null || widget.showValue)
          Padding(
            padding: const EdgeInsets.only(bottom: 6.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (widget.label != null)
                  Row(
                    children: [
                      Text(
                        widget.label!.toUpperCase(),
                        style: fonts.labelSmall?.copyWith(
                          color: colors.textDim,
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (widget.tooltip != null) ...[
                        const SizedBox(width: 4),
                        Tooltip(
                          message: widget.tooltip!,
                          child: Icon(
                            Icons.help_outline,
                            size: 14,
                            color: colors.textDim,
                          ),
                        ),
                      ],
                    ],
                  )
                else
                  const SizedBox.shrink(),

                if (widget.showValue)
                  Row(
                    children: [
                      Container(
                        width: 60,
                        height: 22,
                        decoration: BoxDecoration(
                          color: colors.bgSidebar,
                          border: Border.all(color: colors.border, width: 1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: TextField(
                          controller: _controller,
                          focusNode: _focusNode,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          textAlign: TextAlign.right,
                          style: fonts.labelSmall?.copyWith(
                            color: colors.accent,
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: const InputDecoration(
                            isDense: true,
                            contentPadding: EdgeInsets.fromLTRB(4, 4, 4, 0),
                            border: InputBorder.none,
                          ),
                          onSubmitted: (_) {
                            _commitValue();
                            _focusNode.unfocus();
                          },
                          onTap: () => setState(() => _isEditing = true),
                        ),
                      ),
                      if (widget.suffix != null)
                        Padding(
                          padding: const EdgeInsets.only(left: 4.0),
                          child: Text(
                            widget.suffix!,
                            style: fonts.labelSmall?.copyWith(
                              color: colors.textDim,
                            ),
                          ),
                        ),
                    ],
                  ),
              ],
            ),
          ),

        // Custom Slider
        LayoutBuilder(
          builder: (context, constraints) {
            return GestureDetector(
              onHorizontalDragUpdate: (details) => _updateFromDrag(
                details.localPosition.dx,
                constraints.maxWidth,
              ),
              onTapDown: (details) => _updateFromDrag(
                details.localPosition.dx,
                constraints.maxWidth,
              ),
              onHorizontalDragEnd: (details) =>
                  widget.onChangeEnd?.call(widget.value),
              child: SizedBox(
                height: 24,
                width: constraints.maxWidth,
                child: CustomPaint(
                  painter: _SliderPainter(
                    value: widget.value,
                    min: widget.min,
                    max: widget.max,
                    activeColor: colors.accent,
                    inactiveColor: colors
                        .bgSidebar, // Using bgSidebar as secondary background for track? Or specifically defined?
                    // Vue says: var(--bg-secondary) which maps to var(--bg-sidebar)
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _SliderPainter extends CustomPainter {
  final double value;
  final double min;
  final double max;
  final Color activeColor;
  final Color inactiveColor;

  _SliderPainter({
    required this.value,
    required this.min,
    required this.max,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const trackHeight = 6.0;
    final trackRadius = trackHeight / 2;
    final range = max - min;
    final percent = range == 0 ? 0.0 : ((value - min) / range).clamp(0.0, 1.0);

    final trackRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        0,
        (size.height - trackHeight) / 2,
        size.width,
        trackHeight,
      ),
      Radius.circular(trackRadius),
    );

    // Draw Inactive Track
    final inactivePaint = Paint()..color = inactiveColor;
    canvas.drawRRect(trackRect, inactivePaint);

    // Draw Active Track (Gradient simulation: just solid color for now as per design "activeTrackColor")
    // BUT Vue had a gradient that ends at 'percent'.
    // We can draw a clipped rect on top.

    final activeWidth = size.width * percent;
    if (activeWidth > 0) {
      final activeRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          0,
          (size.height - trackHeight) / 2,
          activeWidth,
          trackHeight,
        ),
        Radius.circular(trackRadius),
      );

      final activePaint = Paint()..color = activeColor;
      canvas.drawRRect(activeRect, activePaint);
    }

    // Draw Thumb
    const thumbRadius = 9.0;
    final thumbDx =
        activeWidth; // Center of thumb is at the end of active track
    final thumbDy = size.height / 2;

    // Shadow
    canvas.drawShadow(
      Path()..addOval(
        Rect.fromCircle(center: Offset(thumbDx, thumbDy), radius: thumbRadius),
      ),
      Colors.black,
      2.0,
      true,
    );

    final thumbPaint = Paint()..color = activeColor;
    canvas.drawCircle(Offset(thumbDx, thumbDy), thumbRadius, thumbPaint);
  }

  @override
  bool shouldRepaint(covariant _SliderPainter oldDelegate) {
    return oldDelegate.value != value || oldDelegate.activeColor != activeColor;
  }
}
