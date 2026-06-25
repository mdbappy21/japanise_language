import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_parsing/path_parsing.dart';

import 'package:japanise_language/data/model/letter/kana_svg_info.dart';
import 'package:japanise_language/data/services/kana_svg_service.dart';

class KanaPracticeWidget extends StatefulWidget {
  const KanaPracticeWidget({
    super.key,
    required this.assetPath,
    required this.character,
  });

  final String assetPath;
  final String character;

  @override
  State<KanaPracticeWidget> createState() => _KanaPracticeWidgetState();
}

class _KanaPracticeWidgetState extends State<KanaPracticeWidget>
    with SingleTickerProviderStateMixin {
  final KanaSvgService _svgService = Get.find<KanaSvgService>();
  final List<Offset> _currentTrace = [];

  late final AnimationController _hintController;

  KanaSvgInfo? _svgInfo;
  List<_PracticeStroke> _strokes = const [];
  int _currentStrokeIndex = 0;
  bool _isComplete = false;
  bool _isChecking = false;
  String _suggestion = 'Loading practice...';

  @override
  void initState() {
    super.initState();
    _hintController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
    _loadSvg();
  }

  @override
  void didUpdateWidget(covariant KanaPracticeWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.assetPath != widget.assetPath) {
      _loadSvg();
    }
  }

  Future<void> _loadSvg() async {
    final info = await _svgService.parseSvg(widget.assetPath);
    final groupedParts = <int, List<_PracticeStrokePart>>{};

    for (final part in info.strokeParts) {
      groupedParts
          .putIfAbsent(part.strokeNumber, () => [])
          .add(
            _PracticeStrokePart(
              silhouette: _parsePath(part.silhouettePathData),
              guide: _parsePath(part.guidePathData),
            ),
          );
    }

    final strokes =
        groupedParts.entries
            .map(
              (entry) => _PracticeStroke(number: entry.key, parts: entry.value),
            )
            .toList()
          ..sort((a, b) => a.number.compareTo(b.number));

    if (!mounted) {
      return;
    }

    setState(() {
      _svgInfo = info;
      _strokes = strokes;
      _currentStrokeIndex = 0;
      _currentTrace.clear();
      _isComplete = strokes.isEmpty;
      _suggestion =
          strokes.isEmpty
              ? 'No stroke information is available.'
              : 'Trace stroke 1 of ${strokes.length}. Start at the blue dot.';
    });
  }

  ui.Path _parsePath(String pathData) {
    final path = ui.Path();
    writeSvgPathDataToPath(pathData, _UiPathProxy(path));
    return path;
  }

  void _startTrace(Offset localPosition, Size canvasSize) {
    if (_isComplete || _strokes.isEmpty) {
      return;
    }

    _hintController
      ..stop()
      ..reset();

    setState(() {
      _currentTrace
        ..clear()
        ..add(_toSvgPosition(localPosition, canvasSize));
      _suggestion =
          'Keep following stroke ${_currentStrokeIndex + 1} to the end.';
    });
  }

  void _updateTrace(Offset localPosition, Size canvasSize) {
    if (_isComplete || _currentTrace.isEmpty) {
      return;
    }

    final point = _toSvgPosition(localPosition, canvasSize);

    if ((_currentTrace.last - point).distance < 3) {
      return;
    }

    setState(() {
      _currentTrace.add(point);
    });
  }

  void _finishTrace() {
    if (_isComplete || _currentTrace.isEmpty || _isChecking) {
      return;
    }

    _isChecking = true;
    final result = _validateTrace(
      trace: _currentTrace,
      stroke: _strokes[_currentStrokeIndex],
    );

    if (result.isCorrect) {
      final nextStrokeIndex = _currentStrokeIndex + 1;

      setState(() {
        _currentTrace.clear();
        _currentStrokeIndex = nextStrokeIndex;
        _isComplete = nextStrokeIndex >= _strokes.length;
        _suggestion =
            _isComplete
                ? 'Congratulations! You wrote ${widget.character} correctly.'
                : 'Correct! Now trace stroke ${nextStrokeIndex + 1} '
                    'of ${_strokes.length}.';
      });
    } else {
      setState(() {
        _currentTrace.clear();
        _suggestion = result.message;
      });
      _hintController.forward(from: 0);
    }

    _isChecking = false;
  }

  void _resetPractice() {
    _hintController
      ..stop()
      ..reset();

    setState(() {
      _currentStrokeIndex = 0;
      _currentTrace.clear();
      _isComplete = _strokes.isEmpty;
      _suggestion =
          _strokes.isEmpty
              ? 'No stroke information is available.'
              : 'Trace stroke 1 of ${_strokes.length}. Start at the blue dot.';
    });
  }

  Offset _toSvgPosition(Offset localPosition, Size canvasSize) {
    final info = _svgInfo!;
    final scale = math.min(
      canvasSize.width / info.viewBoxWidth,
      canvasSize.height / info.viewBoxHeight,
    );
    final horizontalOffset = (canvasSize.width - info.viewBoxWidth * scale) / 2;
    final verticalOffset = (canvasSize.height - info.viewBoxHeight * scale) / 2;

    return Offset(
      (localPosition.dx - horizontalOffset) / scale,
      (localPosition.dy - verticalOffset) / scale,
    );
  }

  _TraceResult _validateTrace({
    required List<Offset> trace,
    required _PracticeStroke stroke,
  }) {
    final userLength = _polylineLength(trace);

    if (trace.length < 4 || userLength < 35) {
      return const _TraceResult.incorrect(
        'That stroke was too short. Follow the orange hint and try again.',
      );
    }

    _GuideScore? bestScore;

    for (final part in stroke.parts) {
      final expected = _samplePath(part.guide, 48);

      if (expected.length < 2) {
        continue;
      }

      final score = _scoreGuide(trace, expected);

      if (bestScore == null || score.totalScore < bestScore.totalScore) {
        bestScore = score;
      }
    }

    if (bestScore == null) {
      return const _TraceResult.incorrect(
        'I could not check this stroke. Follow the orange hint and try again.',
      );
    }

    if (bestScore.startDistance > 145) {
      return const _TraceResult.incorrect(
        'Start closer to the blue dot, then follow the orange hint.',
      );
    }

    if (bestScore.reverseScore + 18 < bestScore.forwardScore) {
      return const _TraceResult.incorrect(
        'The stroke direction is reversed. Follow the orange hint.',
      );
    }

    if (bestScore.coverage < 0.62 ||
        bestScore.averageDistance > 92 ||
        bestScore.userLengthRatio < 0.42) {
      return const _TraceResult.incorrect(
        'Stay closer to the faint stroke. Watch the orange hint and try again.',
      );
    }

    if (bestScore.endDistance > 180) {
      return const _TraceResult.incorrect(
        'Continue the stroke to its endpoint. Follow the orange hint.',
      );
    }

    return const _TraceResult.correct();
  }

  _GuideScore _scoreGuide(List<Offset> trace, List<Offset> expected) {
    final userSamples = _resamplePolyline(trace, 48);
    final forwardScore = _pairedDistance(userSamples, expected);
    final reverseScore = _pairedDistance(
      userSamples,
      expected.reversed.toList(growable: false),
    );
    final averageDistance =
        userSamples
            .map((point) => _distanceToPolyline(point, expected))
            .fold<double>(0, (sum, distance) => sum + distance) /
        userSamples.length;
    final coveredPoints =
        expected.where((point) {
          return _distanceToPolyline(point, trace) <= 105;
        }).length;
    final expectedLength = _polylineLength(expected);
    final userLength = _polylineLength(trace);

    return _GuideScore(
      startDistance: (trace.first - expected.first).distance,
      endDistance: (trace.last - expected.last).distance,
      forwardScore: forwardScore,
      reverseScore: reverseScore,
      averageDistance: averageDistance,
      coverage: coveredPoints / expected.length,
      userLengthRatio: expectedLength == 0 ? 0 : userLength / expectedLength,
    );
  }

  List<Offset> _samplePath(ui.Path path, int sampleCount) {
    final metrics = path.computeMetrics().toList(growable: false);
    final totalLength = metrics.fold<double>(
      0,
      (length, metric) => length + metric.length,
    );

    if (totalLength == 0) {
      return const [];
    }

    return List.generate(sampleCount, (index) {
      var distance = totalLength * index / (sampleCount - 1);

      for (final metric in metrics) {
        if (distance <= metric.length) {
          return metric.getTangentForOffset(distance)?.position ?? Offset.zero;
        }
        distance -= metric.length;
      }

      return metrics.last.getTangentForOffset(metrics.last.length)?.position ??
          Offset.zero;
    });
  }

  List<Offset> _resamplePolyline(List<Offset> points, int sampleCount) {
    if (points.length == 1) {
      return List.filled(sampleCount, points.first);
    }

    final cumulativeLengths = <double>[0];

    for (var index = 1; index < points.length; index++) {
      cumulativeLengths.add(
        cumulativeLengths.last + (points[index] - points[index - 1]).distance,
      );
    }

    final totalLength = cumulativeLengths.last;

    if (totalLength == 0) {
      return List.filled(sampleCount, points.first);
    }

    return List.generate(sampleCount, (sampleIndex) {
      final target = totalLength * sampleIndex / (sampleCount - 1);
      var segmentIndex = 1;

      while (segmentIndex < cumulativeLengths.length &&
          cumulativeLengths[segmentIndex] < target) {
        segmentIndex++;
      }

      if (segmentIndex >= points.length) {
        return points.last;
      }

      final segmentStart = cumulativeLengths[segmentIndex - 1];
      final segmentLength = cumulativeLengths[segmentIndex] - segmentStart;
      final progress =
          segmentLength == 0 ? 0.0 : (target - segmentStart) / segmentLength;

      return Offset.lerp(
        points[segmentIndex - 1],
        points[segmentIndex],
        progress,
      )!;
    });
  }

  double _pairedDistance(List<Offset> first, List<Offset> second) {
    var total = 0.0;

    for (var index = 0; index < first.length; index++) {
      total += (first[index] - second[index]).distance;
    }

    return total / first.length;
  }

  double _polylineLength(List<Offset> points) {
    var length = 0.0;

    for (var index = 1; index < points.length; index++) {
      length += (points[index] - points[index - 1]).distance;
    }

    return length;
  }

  double _distanceToPolyline(Offset point, List<Offset> polyline) {
    if (polyline.length == 1) {
      return (point - polyline.first).distance;
    }

    var shortestDistance = double.infinity;

    for (var index = 1; index < polyline.length; index++) {
      shortestDistance = math.min(
        shortestDistance,
        _distanceToSegment(point, polyline[index - 1], polyline[index]),
      );
    }

    return shortestDistance;
  }

  double _distanceToSegment(Offset point, Offset start, Offset end) {
    final segment = end - start;
    final lengthSquared = segment.dx * segment.dx + segment.dy * segment.dy;

    if (lengthSquared == 0) {
      return (point - start).distance;
    }

    final pointFromStart = point - start;
    final projection = ((pointFromStart.dx * segment.dx +
                pointFromStart.dy * segment.dy) /
            lengthSquared)
        .clamp(0.0, 1.0);
    final closestPoint = start + segment * projection;

    return (point - closestPoint).distance;
  }

  @override
  void dispose() {
    _hintController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final info = _svgInfo;

    if (info == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final messageColor =
        _isComplete ? Colors.green.shade700 : Colors.blueGrey.shade700;

    return Column(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final canvasSize = constraints.biggest;

              return GestureDetector(
                key: const ValueKey('kana-practice-canvas'),
                behavior: HitTestBehavior.opaque,
                onPanStart: (details) {
                  _startTrace(details.localPosition, canvasSize);
                },
                onPanUpdate: (details) {
                  _updateTrace(details.localPosition, canvasSize);
                },
                onPanEnd: (_) => _finishTrace(),
                onPanCancel: _finishTrace,
                child: CustomPaint(
                  painter: _KanaPracticePainter(
                    strokes: _strokes,
                    currentStrokeIndex: _currentStrokeIndex,
                    currentTrace: List<Offset>.of(_currentTrace),
                    hintProgress: Curves.easeInOut.transform(
                      _hintController.value,
                    ),
                    viewBoxSize: Size(info.viewBoxWidth, info.viewBoxHeight),
                    isComplete: _isComplete,
                  ),
                  child: const SizedBox.expand(),
                ),
              );
            },
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
          decoration: BoxDecoration(
            color:
                _isComplete
                    ? Colors.green.withValues(alpha: 0.10)
                    : Colors.blueGrey.withValues(alpha: 0.07),
            border: Border(top: BorderSide(color: Colors.grey.shade300)),
          ),
          child: Row(
            children: [
              Icon(
                _isComplete ? Icons.celebration : Icons.tips_and_updates,
                color: messageColor,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _suggestion,
                  style: TextStyle(
                    color: messageColor,
                    fontWeight: _isComplete ? FontWeight.bold : FontWeight.w500,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Start again',
                onPressed: _resetPractice,
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PracticeStroke {
  const _PracticeStroke({required this.number, required this.parts});

  final int number;
  final List<_PracticeStrokePart> parts;
}

class _PracticeStrokePart {
  const _PracticeStrokePart({required this.silhouette, required this.guide});

  final ui.Path silhouette;
  final ui.Path guide;
}

class _KanaPracticePainter extends CustomPainter {
  const _KanaPracticePainter({
    required this.strokes,
    required this.currentStrokeIndex,
    required this.currentTrace,
    required this.hintProgress,
    required this.viewBoxSize,
    required this.isComplete,
  });

  final List<_PracticeStroke> strokes;
  final int currentStrokeIndex;
  final List<Offset> currentTrace;
  final double hintProgress;
  final Size viewBoxSize;
  final bool isComplete;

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

    final guidePaint =
        Paint()
          ..color = Colors.black.withValues(alpha: 0.12)
          ..style = PaintingStyle.fill;
    final completedPaint =
        Paint()
          ..color = Colors.green.withValues(alpha: 0.55)
          ..style = PaintingStyle.fill;

    for (var strokeIndex = 0; strokeIndex < strokes.length; strokeIndex++) {
      final paint =
          strokeIndex < currentStrokeIndex ? completedPaint : guidePaint;

      for (final part in strokes[strokeIndex].parts) {
        canvas.drawPath(part.silhouette, paint);
      }
    }

    if (!isComplete && currentStrokeIndex < strokes.length) {
      final currentStroke = strokes[currentStrokeIndex];

      if (hintProgress > 0) {
        final hintPaint =
            Paint()
              ..color = Colors.orange.shade700
              ..style = PaintingStyle.stroke
              ..strokeWidth = 128
              ..strokeCap = StrokeCap.round
              ..strokeJoin = StrokeJoin.round;

        for (final part in currentStroke.parts) {
          canvas.save();
          canvas.clipPath(part.silhouette);
          canvas.drawPath(_extractPath(part.guide, hintProgress), hintPaint);
          canvas.restore();
        }
      }

      final start = _firstVisibleStart(currentStroke);

      if (start != null && currentTrace.isEmpty) {
        canvas.drawCircle(start, 28, Paint()..color = Colors.blue.shade600);
        final textPainter = TextPainter(
          text: TextSpan(
            text: '${currentStrokeIndex + 1}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        textPainter.paint(
          canvas,
          start - Offset(textPainter.width / 2, textPainter.height / 2),
        );
      }
    }

    if (currentTrace.isNotEmpty) {
      final tracePath =
          ui.Path()..moveTo(currentTrace.first.dx, currentTrace.first.dy);

      for (final point in currentTrace.skip(1)) {
        tracePath.lineTo(point.dx, point.dy);
      }

      canvas.drawPath(
        tracePath,
        Paint()
          ..color = Colors.blue.shade600.withValues(alpha: 0.85)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 72
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
  }

  Offset? _firstVisibleStart(_PracticeStroke stroke) {
    for (final part in stroke.parts) {
      final metrics = part.guide.computeMetrics().toList(growable: false);
      final metric = metrics.isEmpty ? null : metrics.first;
      final start = metric?.getTangentForOffset(0)?.position;

      if (start != null && part.silhouette.contains(start)) {
        return start;
      }
    }

    if (stroke.parts.isEmpty) {
      return null;
    }

    final metrics = stroke.parts.first.guide.computeMetrics().toList(
      growable: false,
    );
    final metric = metrics.isEmpty ? null : metrics.first;
    return metric?.getTangentForOffset(0)?.position;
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
  bool shouldRepaint(covariant _KanaPracticePainter oldDelegate) {
    return oldDelegate.currentStrokeIndex != currentStrokeIndex ||
        oldDelegate.currentTrace != currentTrace ||
        oldDelegate.hintProgress != hintProgress ||
        oldDelegate.strokes != strokes ||
        oldDelegate.isComplete != isComplete ||
        oldDelegate.viewBoxSize != viewBoxSize;
  }
}

class _GuideScore {
  const _GuideScore({
    required this.startDistance,
    required this.endDistance,
    required this.forwardScore,
    required this.reverseScore,
    required this.averageDistance,
    required this.coverage,
    required this.userLengthRatio,
  });

  final double startDistance;
  final double endDistance;
  final double forwardScore;
  final double reverseScore;
  final double averageDistance;
  final double coverage;
  final double userLengthRatio;

  double get totalScore =>
      startDistance +
      endDistance * 0.4 +
      forwardScore +
      averageDistance * 1.5 +
      (1 - coverage) * 200;
}

class _TraceResult {
  const _TraceResult.correct() : isCorrect = true, message = '';

  const _TraceResult.incorrect(this.message) : isCorrect = false;

  final bool isCorrect;
  final String message;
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
