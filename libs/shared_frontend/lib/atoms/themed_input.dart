import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ThemedInput extends StatefulWidget {
  final String? label;
  final String? placeholder;
  final String value;
  final ValueChanged<String> onChanged;
  final VoidCallback? onSubmitted;
  final String? tooltip;
  final bool isNumeric;

  const ThemedInput({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.placeholder,
    this.onSubmitted,
    this.tooltip,
    this.isNumeric = false,
  });

  @override
  State<ThemedInput> createState() => _ThemedInputState();
}

class _ThemedInputState extends State<ThemedInput> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(ThemedInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value && _controller.text != widget.value) {
      _controller.text = widget.value;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fonts = context.fonts;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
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
          ),
          const SizedBox(height: 8),
        ],
        TextField(
          controller: _controller,
          onChanged: widget.onChanged,
          onSubmitted: (_) => widget.onSubmitted?.call(),
          keyboardType: widget.isNumeric
              ? TextInputType.number
              : TextInputType.text,
          style: TextStyle(color: colors.textMain, fontSize: 14),
          decoration: InputDecoration(
            hintText: widget.placeholder,
            hintStyle: TextStyle(color: colors.textDim.withValues(alpha: 0.5)),
            filled: true,
            fillColor: Colors.black.withValues(alpha: 0.2),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: colors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: colors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: colors.accent),
            ),
          ),
        ),
      ],
    );
  }
}
