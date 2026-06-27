import 'package:get/get.dart';
import 'package:japanise_language/data/model/vocabulary/vocabulary_lesson_info.dart';
import 'package:japanise_language/data/model/vocabulary/vocabulary_lesson_model.dart';
import 'package:japanise_language/data/utils/vocabulary_repository.dart';

class VocabularyController extends GetxController {
  final VocabularyRepository repository;

  VocabularyController(this.repository);

  final RxBool isLoading = false.obs;

  final RxList<VocabularyLessonInfo> lessons = <VocabularyLessonInfo>[].obs;

  final Rxn<VocabularyLessonModel> selectedLesson =
  Rxn<VocabularyLessonModel>();

  Future<void> loadLessons({required String level}) async {
    try {
      isLoading.value = true;

      final result = await repository.getLessons(level: level);

      lessons.assignAll(result);
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadLessonByFile({required String fileName, required String level}) async {
    try {
      isLoading.value = true;

      final lesson =
      await repository.getLesson(fileName: fileName, level: level);

      selectedLesson.value = lesson;
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void clearSelectedLesson() {
    selectedLesson.value = null;
  }

  int get totalLessons => lessons.length;

  bool get hasSelectedLesson =>
      selectedLesson.value != null;
}