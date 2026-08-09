import 'package:japanise_language/data/model/vocabulary/vocabulary_day_info.dart';
import 'package:japanise_language/data/model/vocabulary/vocabulary_lesson_info.dart';
import 'package:japanise_language/data/model/vocabulary/vocabulary_lesson_model.dart';
import 'package:japanise_language/data/model/vocabulary/vocabulary_week_info.dart';
import 'package:japanise_language/data/services/asset_service.dart';

class VocabularyRepository {
  VocabularyRepository(this._assetService);

  final AssetService _assetService;

  // =========================
  // N5 / N4
  // =========================

  Future<List<VocabularyLessonInfo>> getLessons({required String level}) async {
    final json = await _assetService.loadJson(
      'assets/json/$level/vocabulary/vocabulary_lessons.json',
    );

    final String jsonLevel = json['level'] ?? level;

    final List lessons = json['lesson'] ?? json['lessons'] ?? [];

    return lessons
        .map((e) => VocabularyLessonInfo.fromJson(e, jsonLevel))
        .toList();
  }

  // =========================
  // N3 / N2 / N1
  // =========================

  Future<List<VocabularyWeekInfo>> getWeeks({required String level}) async {
    final json = await _assetService.loadJson(
      'assets/json/$level/vocabulary/weeks.json',
    );

    final String jsonLevel = json['level'] ?? level;

    final List weeks = json['weeks'] ?? [];

    return weeks.map((e) => VocabularyWeekInfo.fromJson(e, jsonLevel)).toList();
  }

  Future<List<VocabularyDayInfo>> getDays({
    required String level,
    required String weekFile,
  }) async {
    final json = await _assetService.loadJson(
      'assets/json/$level/vocabulary/$weekFile',
    );

    final int week = json['week'] ?? 0;

    final List days = json['days'] ?? [];

    return days.map((e) => VocabularyDayInfo.fromJson(e, level, week)).toList();
  }

  // =========================
  // Vocabulary Content
  // =========================

  Future<VocabularyLessonModel> getLesson({
    required String level,
    required String fileName,
  }) async {
    final json = await _assetService.loadJson(
      'assets/json/$level/vocabulary/$fileName',
    );

    return VocabularyLessonModel.fromJson(json);
  }
}
