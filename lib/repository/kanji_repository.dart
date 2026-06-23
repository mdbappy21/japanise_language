import 'package:japanise_language/data/model/kanji_lesson_list_model.dart';
import 'package:japanise_language/data/model/kanji_lesson_model.dart';
import 'package:japanise_language/data/services/asset_service.dart';

class KanjiRepository {
  KanjiRepository(this._assetService);

  final AssetService _assetService;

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
}