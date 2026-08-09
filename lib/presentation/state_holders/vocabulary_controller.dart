import 'package:get/get.dart';

import 'package:japanise_language/data/model/vocabulary/vocabulary_day_info.dart';
import 'package:japanise_language/data/model/vocabulary/vocabulary_lesson_info.dart';
import 'package:japanise_language/data/model/vocabulary/vocabulary_lesson_model.dart';
import 'package:japanise_language/data/model/vocabulary/vocabulary_week_info.dart';

import 'package:japanise_language/data/utils/vocabulary_repository.dart';

class VocabularyController extends GetxController {
  final VocabularyRepository repository;

  VocabularyController(this.repository);

  final RxBool isLoading = false.obs;

  // N5 / N4
  final RxList<VocabularyLessonInfo> lessons = <VocabularyLessonInfo>[].obs;

  // N3 / N2 / N1
  final RxList<VocabularyWeekInfo> weeks = <VocabularyWeekInfo>[].obs;

  final RxList<VocabularyDayInfo> days = <VocabularyDayInfo>[].obs;

  final Rxn<VocabularyLessonModel> selectedLesson =
      Rxn<VocabularyLessonModel>();

  // ==========================================
  // N5 / N4
  // ==========================================

  Future<void> loadLessons({required String level}) async {
    try {
      isLoading.value = true;

      final result = await repository.getLessons(level: level);

      lessons.assignAll(result);
    } catch (e) {
      Get.snackbar("Error lod lessons: ", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ==========================================
  // N3 / N2 / N1
  // ==========================================

  Future<void> loadWeeks({required String level}) async {
    try {
      isLoading.value = true;

      weeks.clear();
      days.clear();

      final result = await repository.getWeeks(level: level);

      weeks.assignAll(result);
    } catch (e) {
      Get.snackbar("Error load weeks", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadDays({
    required String level,
    required String weekFile,
  }) async {
    try {
      isLoading.value = true;

      days.clear();

      final result = await repository.getDays(level: level, weekFile: weekFile);

      days.assignAll(result);
    } catch (e) {
      Get.snackbar("Error load days", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ==========================================
  // Vocabulary Detail
  // ==========================================

  Future<void> loadLessonByFile({
    required String fileName,
    required String level,
  }) async {
    try {
      isLoading.value = true;

      final lesson = await repository.getLesson(
        fileName: fileName,
        level: level,
      );

      selectedLesson.value = lesson;
    } catch (e) {
      Get.snackbar("Error lessonbyfiles", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void clearSelectedLesson() {
    selectedLesson.value = null;
  }

  void clearDays() {
    days.clear();
  }

  int get totalLessons => lessons.length;

  int get totalWeeks => weeks.length;

  int get totalDays => days.length;

  bool get hasSelectedLesson => selectedLesson.value != null;
}
