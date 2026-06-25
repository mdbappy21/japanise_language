import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_parsing/path_parsing.dart';

import 'package:japanise_language/data/model/letter/kana_svg_info.dart';
import 'package:japanise_language/data/services/kana_svg_service.dart';
import 'package:japanise_language/presentation/state_holders/kana_animation_controller.dart';

class KanaStrokeAnimationWidget extends StatefulWidget {
  const KanaStrokeAnimationWidget({super.key, required this.assetPath});

  final String assetPath;

  @override
  State<KanaStrokeAnimationWidget> createState() =>
      _KanaStrokeAnimationWidgetState();
}

class _KanaStrokeAnimationWidgetState extends State<KanaStrokeAnimationWidget> {
  final KanaSvgService svgService = Get.find<KanaSvgService>();
  final KanaAnimationController animation = Get.find<KanaAnimationController>();

  KanaSvgInfo? svgInfo;
  List<_DrawableStrokePart> strokeParts = const [];

  @override
  void initState() {
    super.initState();
    _loadSvg();
  }

  @override
  void didUpdateWidget(covariant KanaStrokeAnimationWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.assetPath != widget.assetPath) {
      _loadSvg();
    }
  }

  Future<void> _loadSvg() async {
    final info = await svgService.parseSvg(widget.assetPath);

    if (!mounted) {
      return;
    }

    svgInfo = info;
    strokeParts = info.strokeParts
        .map(
          (part) => _DrawableStrokePart(
            strokeNumber: part.strokeNumber,
            silhouette: _parsePath(part.silhouettePathData),
            guide: _parsePath(part.guidePathData),
          ),
        )
        .toList(growable: false);

    animation.startAnimation(strokeCount: info.strokeCount);
    setState(() {});
  }

  ui.Path _parsePath(String pathData) {
    final path = ui.Path();
    writeSvgPathDataToPath(pathData, _UiPathProxy(path));
    return path;
  }

  @override
  void dispose() {
    animation.stopAnimation();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final info = svgInfo;

    if (info == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Obx(() {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              '${animation.currentStroke.value}'
              ' / '
              '${animation.totalStrokes.value}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: CustomPaint(
              painter: _KanaStrokePainter(
                strokeParts: strokeParts,
                currentStroke: animation.currentStroke.value,
                strokeProgress: animation.strokeProgress.value,
                viewBoxSize: Size(info.viewBoxWidth, info.viewBoxHeight),
              ),
              child: const SizedBox.expand(),
            ),
          ),
        ],
      );
    });
  }
}

class _DrawableStrokePart {
  const _DrawableStrokePart({
    required this.strokeNumber,
    required this.silhouette,
    required this.guide,
  });

  final int strokeNumber;
  final ui.Path silhouette;
  final ui.Path guide;
}

class _KanaStrokePainter extends CustomPainter {
  const _KanaStrokePainter({
    required this.strokeParts,
    required this.currentStroke,
    required this.strokeProgress,
    required this.viewBoxSize,
  });

  final List<_DrawableStrokePart> strokeParts;
  final int currentStroke;
  final double strokeProgress;
  final Size viewBoxSize;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(
      size.width / viewBoxSize.width,
      size.height / viewBoxSize.height,
    );
    final horizontalOffset = (size.width - viewBoxSize.width * scale) / 2;
    final verticalOffset = (size.height - viewBoxSize.height * scale) / 2;

    canvas
      ..translate(horizontalOffset, verticalOffset)
      ..scale(scale);

    final fillPaint =
        Paint()
          ..color = Colors.black
          ..style = PaintingStyle.fill;
    final strokePaint =
        Paint()
          ..color = Colors.black
          ..style = PaintingStyle.stroke
          ..strokeWidth = 128
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round;

    for (final part in strokeParts) {
      if (part.strokeNumber < currentStroke) {
        canvas.drawPath(part.silhouette, fillPaint);
        continue;
      }

      if (part.strokeNumber != currentStroke) {
        continue;
      }

      canvas.save();
      canvas.clipPath(part.silhouette);
      canvas.drawPath(_extractPath(part.guide, strokeProgress), strokePaint);
      canvas.restore();
    }
  }

  ui.Path _extractPath(ui.Path path, double progress) {
    final metrics = path.computeMetrics().toList(growable: false);
    final totalLength = metrics.fold<double>(
      0,
      (length, metric) => length + metric.length,
    );
    var remainingLength = totalLength * progress.clamp(0.0, 1.0);
    final result = ui.Path();

    for (final metric in metrics) {
      if (remainingLength <= 0) {
        break;
      }

      final extractedLength = remainingLength.clamp(0.0, metric.length);
      result.addPath(metric.extractPath(0, extractedLength), Offset.zero);
      remainingLength -= metric.length;
    }

    return result;
  }

  @override
  bool shouldRepaint(covariant _KanaStrokePainter oldDelegate) {
    return oldDelegate.currentStroke != currentStroke ||
        oldDelegate.strokeProgress != strokeProgress ||
        oldDelegate.strokeParts != strokeParts ||
        oldDelegate.viewBoxSize != viewBoxSize;
  }
}

class _UiPathProxy extends PathProxy {
  _UiPathProxy(this.path);

  final ui.Path path;

  @override
  void close() => path.close();

  @override
  void cubicTo(
    double x1,
    double y1,
    double x2,
    double y2,
    double x3,
    double y3,
  ) {
    path.cubicTo(x1, y1, x2, y2, x3, y3);
  }

  @override
  void lineTo(double x, double y) => path.lineTo(x, y);

  @override
  void moveTo(double x, double y) => path.moveTo(x, y);
}
