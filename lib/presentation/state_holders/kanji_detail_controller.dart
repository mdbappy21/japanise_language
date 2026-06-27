import 'package:get/get.dart';
import 'package:japanise_language/data/model/kanji/kanji_lesson_model.dart';
import 'package:japanise_language/data/utils/kanji_repository.dart';

class KanjiDetailController extends GetxController {

  KanjiDetailController(this._repository);

  final KanjiRepository _repository;

  bool _loading = false;

  bool get loading => _loading;

  KanjiLessonModel? _lesson;

  KanjiLessonModel? get lesson => _lesson;

  Future<void> loadLesson({
    required String level,
    required String file,
  }) async {

    _loading = true;

    update();

    _lesson = await _repository.getLesson(
      level: level,
      fileName: file,
    );

    _loading = false;

    update();
  }

  Future<void> loadDay({
    required String level,
    required String weekFolder,
    required String file,
  }) async {
    _loading = true;

    update();

    _lesson = await _repository.getDay(
      level: level,
      weekFolder: weekFolder,
      dayFile: file,
    );

    _loading = false;

    update();
  }
}