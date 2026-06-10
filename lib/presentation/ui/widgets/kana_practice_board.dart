import 'package:flutter/material.dart';
import 'package:japanise_language/presentation/ui/widgets/kana_practice_painter.dart';

class KanaPracticeBoard extends StatefulWidget {
  final String letter;
  final double size;
  final ValueChanged<bool>? onDrawingChanged;

  const KanaPracticeBoard({
    super.key,
    required this.letter,
    this.size = 300,
    this.onDrawingChanged,
  });

  @override
  State<KanaPracticeBoard> createState() => _KanaPracticeBoardState();
}

class _KanaPracticeBoardState extends State<KanaPracticeBoard> {
  final List<DrawPoint> points = [];

  void clear() {
    setState(points.clear);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'নিজে লিখে প্র্যাকটিস করুন',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1F4D43),
          ),
        ),

        const SizedBox(height: 12),

        GestureDetector(
          onPanStart: (details) {
            widget.onDrawingChanged?.call(true);
            setState(() {
              points.add(DrawPoint(details.localPosition));
            });
          },
          onPanUpdate: (details) {
            setState(() {
              points.add(DrawPoint(details.localPosition));
            });
          },
          onPanEnd: (_) {
            widget.onDrawingChanged?.call(false);
            points.add(DrawPoint(null));
          },
          onPanCancel: () {
            widget.onDrawingChanged?.call(false);
          },
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: Colors.pink.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE7A4AE)),
            ),
            child: Stack(
              children: [
                Center(
                  child: Text(
                    widget.letter,
                    style: TextStyle(
                      fontSize: 190,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.withValues(alpha: 0.16),
                    ),
                  ),
                ),
                CustomPaint(
                  size: Size(widget.size, widget.size),
                  painter: KanaPracticePainter(points),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        OutlinedButton.icon(
          onPressed: clear,
          icon: const Icon(Icons.refresh),
          label: const Text('Clear'),
        ),
      ],
    );
  }
}