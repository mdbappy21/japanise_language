import 'package:japanise_language/data/model/vocabulary/vocabulary_lesson_info.dart';
import 'package:japanise_language/data/model/vocabulary/vocabulary_lesson_model.dart';
import 'package:japanise_language/data/services/asset_service.dart';

class VocabularyRepository {
  VocabularyRepository(this._assetService);

  final AssetService _assetService;

  Future<List<VocabularyLessonInfo>> getLessons({required String level,}) async {

    final json = await _assetService.loadJson(
      'assets/json/$level/vocabulary/vocabulary_lessons.json',
    );
    print('--------------location: $json----------------');
    final String jsonLevel = json['level'];

    final List lessons = json['lesson'] ?? json['lessons'] ?? [];

    return lessons.map((e) => VocabularyLessonInfo.fromJson(e, jsonLevel)).toList();
  }

  Future<VocabularyLessonModel> getLesson({required String level, required String fileName,}) async {
    final json = await _assetService.loadJson(
      'assets/json/$level/vocabulary/$fileName',
    );

    print('--------------location: $json----------------');
    return VocabularyLessonModel.fromJson(json);
  }
}