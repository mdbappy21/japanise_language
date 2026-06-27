import 'package:japanise_language/data/model/grammar/grammar_lesson_info_model.dart';
import 'package:japanise_language/data/model/grammar/grammar_lesson_model.dart';
import 'package:japanise_language/data/services/asset_service.dart';

class GrammarRepository {
  final AssetService _assetService;

  GrammarRepository(this._assetService);

  Future<List<GrammarLessonInfoModel>> getLessons(
      String level) async {

    final data = await _assetService.loadJson(
      'assets/json/$level/grammar/grammar_lessons.json',
    );

    return (data['lessons'] as List)
        .map(
          (e) => GrammarLessonInfoModel.fromJson(
        e as Map<String, dynamic>,
      ),
    )
        .toList();
  }

  Future<GrammarLessonModel> getLesson({
    required String level,
    required String fileName,
  }) async {

    final data = await _assetService.loadJson(
      'assets/json/$level/grammar/$fileName',
    );

    return GrammarLessonModel.fromJson(data);
  }
}