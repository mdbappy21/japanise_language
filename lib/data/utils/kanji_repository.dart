import 'package:japanise_language/data/model/kanji/kanji_lesson_list_model.dart';
import 'package:japanise_language/data/model/kanji/kanji_lesson_model.dart';
import 'package:japanise_language/data/model/kanji/kanji_week_model.dart';
import 'package:japanise_language/data/model/kanji/kanji_weeks_model.dart';
import 'package:japanise_language/data/services/asset_service.dart';

class KanjiRepository {
  KanjiRepository(this._assetService);

  final AssetService _assetService;

  // ===============================
  // N5 / N4
  // ===============================

  Future<KanjiLessonListModel> getLessonList({
    required String level,
  }) async {
    final json = await _assetService.loadJson(
      'assets/json/$level/kanji/kanji_lessons.json',
    );

    return KanjiLessonListModel.fromJson(json);
  }

  Future<KanjiLessonModel> getLesson({
    required String level,
    required String fileName,
  }) async {
    final json = await _assetService.loadJson(
      'assets/json/$level/kanji/$fileName',
    );

    return KanjiLessonModel.fromJson(json);
  }

  // ===============================
  // N3
  // ===============================

  Future<KanjiWeeksModel> getWeeks({
    required String level,
  }) async {
    final json = await _assetService.loadJson(
      'assets/json/$level/kanji/weeks.json',
    );

    return KanjiWeeksModel.fromJson(json);
  }

  Future<KanjiWeekModel> getWeek({
    required String level,
    required String weekFolder,
  }) async {
    final json = await _assetService.loadJson(
      'assets/json/$level/kanji/$weekFolder/week.json',
    );

    return KanjiWeekModel.fromJson(json);
  }

  Future<KanjiLessonModel> getDay({
    required String level,
    required String weekFolder,
    required String dayFile,
  }) async {
    final json = await _assetService.loadJson(
      'assets/json/$level/kanji/$weekFolder/$dayFile',
    );

    return KanjiLessonModel.fromJson(json);
  }
}