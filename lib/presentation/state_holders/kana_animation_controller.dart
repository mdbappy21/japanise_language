import 'dart:async';
import 'dart:math' as math;

import 'package:get/get.dart';

class KanaAnimationController extends GetxController {
  final RxInt currentStroke = 0.obs;

  final RxInt totalStrokes = 0.obs;

  final RxDouble strokeProgress = 0.0.obs;

  Timer? _timer;
  Stopwatch? _stopwatch;

  static const _strokeDuration = Duration(milliseconds: 800);
  static const _pauseDuration = Duration(milliseconds: 200);

  void startAnimation({required int strokeCount}) {
    _timer?.cancel();

    totalStrokes.value = strokeCount;
    currentStroke.value = strokeCount == 0 ? 0 : 1;
    strokeProgress.value = 0;

    if (strokeCount == 0) {
      return;
    }

    _stopwatch = Stopwatch()..start();

    _timer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      final elapsed = _stopwatch!.elapsedMilliseconds;
      final cycleDuration =
          _strokeDuration.inMilliseconds + _pauseDuration.inMilliseconds;
      final completedStrokes = elapsed ~/ cycleDuration;

      if (completedStrokes >= strokeCount) {
        currentStroke.value = strokeCount;
        strokeProgress.value = 1;
        timer.cancel();
        _stopwatch?.stop();
        return;
      }

      currentStroke.value = completedStrokes + 1;

      final elapsedInStroke = elapsed % cycleDuration;
      strokeProgress.value = math.min(
        elapsedInStroke / _strokeDuration.inMilliseconds,
        1.0,
      );
    });
  }

  void stopAnimation() {
    _timer?.cancel();
    _stopwatch?.stop();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
