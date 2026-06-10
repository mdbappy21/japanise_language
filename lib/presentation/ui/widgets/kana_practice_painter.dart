import 'package:flutter/material.dart';

class DrawPoint {
  final Offset? point;

  DrawPoint(this.point);
}

class KanaPracticePainter extends CustomPainter {
  final List<DrawPoint> points;

  KanaPracticePainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1F4D43)
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < points.length - 1; i++) {
      final p1 = points[i].point;
      final p2 = points[i + 1].point;

      if (p1 != null && p2 != null) {
        canvas.drawLine(p1, p2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant KanaPracticePainter oldDelegate) => true;
}