import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_frontend/shared_frontend.dart';

class TorqueChart extends StatefulWidget {
  final int currentValue;
  final int min;
  final int max;
  final int sampleCount;
  final bool isVertical;
  final String label;
  final Color color;

  const TorqueChart({
    super.key,
    required this.currentValue,
    this.min = -10000,
    this.max = 10000,
    this.sampleCount = 300,
    this.isVertical = false,
    this.label = 'Torque',
    this.color = const Color(0xFF4CAF50), // Default Green
  });

  @override
  State<TorqueChart> createState() => _TorqueChartState();
}

class _TorqueChartState extends State<TorqueChart>
    with SingleTickerProviderStateMixin {
  final List<int> _history = [];
  late Ticker _ticker;

  // We optimize by not using setState inside the ticker for drawing if possible,
  // but for CustomPainter to repaint, we usually need a RepaintBoundary or notify it.
  // Using a ValueNotifier for the painter is a good optimization pattern.
  final ValueNotifier<int> _paintTrigger = ValueNotifier(0);

  @override
  void initState() {
    super.initState();
    // Fill history with 0s
    _history.addAll(List.filled(widget.sampleCount, 0));

    // Ticker for 60fps update simulation (or sync with Flutter frame)
    _ticker = createTicker((elapsed) {
      // In a real app the data might come from the stream,
      // but here we just update the visual buffer.
      // Actually, data update should happen when prop changes or stream fires.
      // The Vue app had a setInterval to push `currentValue`.
      // We can replicate that logic: push current value every frame?
      // Or 60hz?
      // Let's rely on the widget rebuild to push data?
      // No, widget rebuild might not happen at 60hz if value is stable (Flutter optimization),
      // but we want the chart to SCROLL even if value is constant.
      _updateHistory();
    });
    _ticker.start();
  }

  void _updateHistory() {
    _history.add(widget.currentValue);
    if (_history.length > widget.sampleCount) {
      _history.removeAt(0);
    }
    _paintTrigger.value++;
  }

  @override
  void dispose() {
    _ticker.dispose();
    _paintTrigger.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border.all(color: context.colors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.label,
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                widget.currentValue.toString(),
                style: const TextStyle(
                  fontFamily: 'JetBrains Mono',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ClipRect(
              child: CustomPaint(
                painter: _ChartPainter(
                  history: _history,
                  min: widget.min,
                  max: widget.max,
                  color: widget.color,
                  isVertical: widget.isVertical,
                  repaint: _paintTrigger,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  final List<int> history;
  final int min;
  final int max;
  final Color color;
  final bool isVertical;

  _ChartPainter({
    required this.history,
    required this.min,
    required this.max,
    required this.color,
    required this.isVertical,
    required Listenable repaint,
  }) : super(repaint: repaint);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Glow Effect
    final glowPaint = Paint()
      ..color = color.withValues(alpha: 0.6)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);

    final range = max - min;
    final zeroLinePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.1)
      ..strokeWidth = 1;

    // Draw Zero Line
    if (isVertical) {
      final zeroX = ((0 - min) / range) * size.width;
      canvas.drawLine(
        Offset(zeroX, 0),
        Offset(zeroX, size.height),
        zeroLinePaint,
      );
    } else {
      final zeroY = size.height - ((0 - min) / range) * size.height;
      canvas.drawLine(
        Offset(0, zeroY),
        Offset(size.width, zeroY),
        zeroLinePaint,
      );
    }

    if (history.isEmpty) return;

    final path = Path();
    bool first = true;

    for (int i = 0; i < history.length; i++) {
      final val = history[i].clamp(min, max);
      final normalized = (val - min) / range;

      double x, y;

      if (isVertical) {
        // Vertical: Value on X, Time on Y
        // Oldest at Top (0), Newest at Bottom (height)
        x = normalized * size.width;
        y = (i / (history.length - 1)) * size.height;
      } else {
        // Horizontal: Time on X, Value on Y
        // Y inverted (0 at top)
        y = size.height - (normalized * size.height);
        x = (i / (history.length - 1)) * size.width;
      }

      if (first) {
        path.moveTo(x, y);
        first = false;
      } else {
        path.lineTo(x, y);
      }
    }

    // Draw Glow then Path
    canvas.drawPath(path, glowPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ChartPainter oldDelegate) {
    return true; // We rely on the Listenable to trigger repaints efficiently
  }
}
