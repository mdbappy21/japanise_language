import 'package:get/get.dart';
import 'package:japanise_language/data/model/grammar/grammar_lesson_info_model.dart';
import 'package:japanise_language/data/model/grammar/grammar_lesson_model.dart';
import 'package:japanise_language/data/utils/grammar_repository.dart';

class GrammarController extends GetxController {
  final GrammarRepository repository;

  GrammarController(this.repository);

  final RxBool isLoading = false.obs;

  final RxList<GrammarLessonInfoModel> lessons = <GrammarLessonInfoModel>[].obs;

  final Rx<GrammarLessonModel?> lesson = Rx<GrammarLessonModel?>(null);

  Future<void> loadLessons(String level) async {
    try {
      isLoading.value = true;

      lessons.value = await repository.getLessons(level);
    } catch (e, s) {
      print("GRAMMAR ERROR: $e");
      print(s);

      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadLesson({
    required String level,
    required String fileName,
  }) async {
    try {
      isLoading.value = true;

      lesson.value = await repository.getLesson(
        level: level, fileName: fileName,
      );
    } catch (e, s) {
      print("GRAMMAR DETAILS ERROR: $e");
      print(s);

      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
