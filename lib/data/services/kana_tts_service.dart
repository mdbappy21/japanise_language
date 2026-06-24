import 'package:flutter_tts/flutter_tts.dart';

class KanaTtsService {
  final FlutterTts _tts = FlutterTts();

  Future<void> speak(String text) async {
    await _tts.setLanguage('ja-JP');
    await _tts.setSpeechRate(0.4);
    await _tts.speak(text);
  }
}