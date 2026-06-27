import 'package:get/get.dart';
import 'package:japanise_language/data/model/kanji/kanji_lesson_list_model.dart';
import 'package:japanise_language/data/utils/kanji_repository.dart';

class KanjiLessonController extends GetxController {

  KanjiLessonController(this._repository);

  final KanjiRepository _repository;

  bool _loading = false;

  bool get loading => _loading;

  KanjiLessonListModel? _lessonList;

  KanjiLessonListModel? get lessonList => _lessonList;

  Future<void> loadLessons(String level) async {

    _loading = true;

    update();

    _lessonList = await _repository.getLessonList(
      level: level,
    );

    _loading = false;

    update();
  }
}