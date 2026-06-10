import 'package:flutter/material.dart';

class StrokeData {
  final String letter;
  final List<Path> strokes;

  StrokeData({
    required this.letter,
    required this.strokes,
  });
}

final Map<String, StrokeData> kanaStrokeMap = {
  'あ': StrokeData(
    letter: 'あ',
    strokes: [
      Path()
        ..moveTo(70, 80)
        ..quadraticBezierTo(130, 100, 220, 70),

      Path()
        ..moveTo(145, 40)
        ..quadraticBezierTo(120, 140, 140, 220),

      Path()
        ..moveTo(70, 220)
        ..quadraticBezierTo(130, 120, 240, 170)
        ..quadraticBezierTo(220, 250, 120, 235),
    ],
  ),
};