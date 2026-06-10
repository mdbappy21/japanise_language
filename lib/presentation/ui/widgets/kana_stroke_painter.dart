import 'package:flutter/material.dart';

class KanaStrokePainter extends CustomPainter {
  final List<Path> strokes;
  final double progress;

  KanaStrokePainter({
    required this.strokes,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final activePaint = Paint()
      ..color = Colors.teal.shade900
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final scaleX = size.width / 300;
    final scaleY = size.height / 300;

    canvas.save();
    canvas.scale(scaleX, scaleY);

    for (final stroke in strokes) {
      canvas.drawPath(stroke, bgPaint);
    }

    final total = strokes.length;
    final currentProgress = progress * total;

    for (int i = 0; i < strokes.length; i++) {
      final strokeProgress = (currentProgress - i).clamp(0.0, 1.0);

      if (strokeProgress <= 0) continue;

      for (final metric in strokes[i].computeMetrics()) {
        final animatedPath = metric.extractPath(
          0,
          metric.length * strokeProgress,
        );
        canvas.drawPath(animatedPath, activePaint);
      }
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant KanaStrokePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}