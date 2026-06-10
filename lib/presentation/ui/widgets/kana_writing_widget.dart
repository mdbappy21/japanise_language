import 'package:flutter/material.dart';
import 'package:japanise_language/data/model/kana_stroke_data.dart';
import 'package:japanise_language/presentation/ui/widgets/kana_practice_painter.dart';
import 'package:japanise_language/presentation/ui/widgets/kana_stroke_painter.dart';

class KanaWritingWidget extends StatefulWidget {
  final StrokeData strokeData;
  final double size;

  const KanaWritingWidget({
    super.key,
    required this.strokeData,
    this.size = 300,
  });

  @override
  State<KanaWritingWidget> createState() => _KanaWritingWidgetState();
}

class _KanaWritingWidgetState extends State<KanaWritingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  bool _writeMode = false;
  final List<DrawPoint> _points = [];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(
        milliseconds: widget.strokeData.strokes.length * 700,
      ),
    );
  }

  void play() {
    setState(() {
      _writeMode = false;
      _points.clear();
    });

    _controller.forward(from: 0);
  }

  void write() {
    _controller.stop();

    setState(() {
      _writeMode = true;
      _points.clear();
    });
  }

  void clear() {
    setState(() {
      _points.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double boardSize = screenHeight < 750 ? 220 : widget.size;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.strokeData.letter,
          style: const TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onPanStart: _writeMode
              ? (details) {
            setState(() {
              _points.add(DrawPoint(details.localPosition));
            });
          }
              : null,
          onPanUpdate: _writeMode
              ? (details) {
            setState(() {
              _points.add(DrawPoint(details.localPosition));
            });
          }
              : null,
          onPanEnd: _writeMode
              ? (_) {
            setState(() {
              _points.add(DrawPoint(null));
            });
          }
              : null,
          child: Container(
            width: boardSize,
            height: boardSize,
            decoration: BoxDecoration(
              color: Colors.pink.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE7A4AE)),
            ),
            child: Stack(
              children: [
                if (_writeMode)
                Center(
                  child: Text(
                    widget.strokeData.letter,
                    style: TextStyle(
                      fontSize: boardSize * 0.7,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.withValues(alpha: 0.14),
                    ),
                  ),
                ),

                if (!_writeMode)
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      return CustomPaint(
                        size: Size(boardSize, boardSize),
                        painter: KanaStrokePainter(
                          strokes: widget.strokeData.strokes,
                          progress: _controller.value,
                        ),
                      );
                    },
                  ),

                if (_writeMode)
                  CustomPaint(
                    size: Size(boardSize, boardSize),
                    painter: KanaPracticePainter(_points),
                  ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 10),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40,vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: play,
                icon: const Icon(Icons.play_arrow, size: 18),
                label: const Text('Play'),
              ),

              const SizedBox(height: 16),

              OutlinedButton.icon(
                onPressed: write,
                icon: const Icon(Icons.edit, size: 18),
                label: const Text('Write'),
              ),

              if (_writeMode) ...[
                const SizedBox(width: 8),
                IconButton(
                  onPressed: clear,
                  icon: const Icon(Icons.refresh),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}