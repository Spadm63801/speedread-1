import 'dart:math';

import 'package:material_ui/material_ui.dart';

class SevenDayBarChart extends StatelessWidget {
  const SevenDayBarChart({
    super.key,
    required this.values,
    required this.color,
    this.unit = 'WPM',
    this.height = 140,
  });

  final List<double> values;
  final Color color;
  final String unit;
  final double height;

  static const _dayLabels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final labels = List.generate(7, (i) {
      final d = now.subtract(Duration(days: 6 - i));
      return _dayLabels[d.weekday - 1];
    });
    final maxVal = values.isEmpty ? 1.0 : max(1.0, values.reduce(max));
    final cs = Theme.of(context).colorScheme;

    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(7, (i) {
          final v = i < values.length ? values[i] : 0.0;
          final ratio = (v / maxVal).clamp(0.06, 1.0);
          final isToday = i == 6;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (v > 0)
                    Text(
                      v.round().toString(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: isToday ? color : cs.onSurfaceVariant,
                      ),
                    ),
                  const SizedBox(height: 4),
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: ratio),
                        duration: Duration(milliseconds: 450 + (i * 55)),
                        curve: Curves.easeOutCubic,
                        builder: (context, animVal, _) {
                          return FractionallySizedBox(
                            heightFactor: animVal,
                            widthFactor: 0.72,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: v <= 0
                                      ? [
                                          cs.surfaceContainerHighest,
                                          cs.surfaceContainerHighest,
                                        ]
                                      : isToday
                                          ? [color, color.withValues(alpha: 0.7)]
                                          : [
                                              color.withValues(alpha: 0.65),
                                              color.withValues(alpha: 0.35),
                                            ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    labels[i],
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: isToday ? FontWeight.bold : FontWeight.w500,
                      color: isToday ? cs.primary : cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class SmoothTrendChart extends StatelessWidget {
  const SmoothTrendChart({
    super.key,
    required this.values,
    required this.color,
    this.height = 150,
    this.fill = true,
  });

  final List<double> values;
  final Color color;
  final double height;
  final bool fill;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, progress, _) {
        return SizedBox(
          height: height,
          width: double.infinity,
          child: CustomPaint(
            painter: _TrendLinePainter(
              values: values,
              color: color,
              gridColor: cs.outlineVariant.withValues(alpha: 0.4),
              progress: progress,
              fill: fill,
            ),
          ),
        );
      },
    );
  }
}

class _TrendLinePainter extends CustomPainter {
  _TrendLinePainter({
    required this.values,
    required this.color,
    required this.gridColor,
    required this.progress,
    required this.fill,
  });

  final List<double> values;
  final Color color;
  final Color gridColor;
  final double progress;
  final bool fill;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;

    for (var i = 0; i <= 3; i++) {
      final y = size.height * (i / 3);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    if (values.isEmpty || values.every((v) => v == 0)) return;

    final maxVal = max(1.0, values.reduce(max) * 1.15);
    final minVal = max(0.0, values.reduce(min) * 0.85);
    final range = max(1.0, maxVal - minVal);
    final stepX =
        values.length > 1 ? size.width / (values.length - 1) : size.width;

    final points = List<Offset>.generate(values.length, (i) {
      final x = values.length > 1 ? i * stepX : size.width / 2;
      final normalized = ((values[i] - minVal) / range).clamp(0.0, 1.0);
      final y = size.height - (normalized * (size.height - 16)) - 8;
      return Offset(x, y);
    });

    final visibleCount = max(1, (points.length * progress).ceil());
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < visibleCount; i++) {
      final prev = points[i - 1];
      final curr = points[i];
      final ctrlX = (prev.dx + curr.dx) / 2;
      path.cubicTo(ctrlX, prev.dy, ctrlX, curr.dy, curr.dx, curr.dy);
    }

    if (fill && visibleCount > 1) {
      final fillPath = Path.from(path)
        ..lineTo(points[visibleCount - 1].dx, size.height)
        ..lineTo(points.first.dx, size.height)
        ..close();
      final fillPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color.withValues(alpha: 0.28),
            color.withValues(alpha: 0.02),
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
      canvas.drawPath(fillPath, fillPaint);
    }

    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, linePaint);

    final dotPaint = Paint()..color = color;
    final haloPaint = Paint()..color = color.withValues(alpha: 0.2);
    for (var i = 0; i < visibleCount; i++) {
      canvas.drawCircle(points[i], 6, haloPaint);
      canvas.drawCircle(points[i], 3.2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _TrendLinePainter old) =>
      old.progress != progress || old.values != values || old.color != color;
}
