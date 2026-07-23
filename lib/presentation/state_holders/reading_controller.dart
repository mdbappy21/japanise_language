import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/model/reading/reading_detail_model.dart';
import 'package:japanise_language/data/model/reading/reading_lesson_model.dart';
import 'package:japanise_language/data/utils/reading_repository.dart';

class ReadingController extends GetxController {
  final ReadingRepository _repository;

  ReadingController(this._repository);

  bool isLoading = false;

  String currentLevel = 'n5';

  List<ReadingLessonModel> lessons = [];

  ReadingDetailModel? lesson;

  @override
  void onInit() {
    super.onInit();
  }

  /// Load all reading lessons
  Future<void> loadLessons(String level) async {
    try {
      isLoading = true;
      update();

      currentLevel = level;

      lessons = await _repository.loadLessons(
        level: level,
      );
    } catch (e) {
      debugPrint(e.toString());

      Get.snackbar(
        'Error',
        e.toString(),
      );
    } finally {
      isLoading = false;
      update();
    }
  }

  /// Load a single lesson
  Future<void> loadLesson(String lessonFile) async {
    try {
      isLoading = true;
      update();

      lesson = await _repository.loadLesson(
        level: currentLevel,
        lessonFile: lessonFile,
      );
    } catch (e) {
      debugPrint(e.toString());

      Get.snackbar(
        'Error',
        e.toString(),
      );
    } finally {
      isLoading = false;
      update();
    }
  }

  /// Refresh lesson list
  Future<void> refreshLessons() async {
    await loadLessons(currentLevel);
  }

  /// Clear loaded lesson
  void clearLesson() {
    lesson = null;
    update();
  }
}