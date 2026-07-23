import 'package:get/get.dart';
import 'package:japanise_language/data/model/lesson_mock_test/lesson_mock_test_model.dart';
import 'package:japanise_language/data/utils/lesson_mock_test_repository.dart';

class LessonMockController extends GetxController {
  LessonMockController(this._repository);

  final LessonMockTestRepository _repository;

  /// N5 / N4 / N3 / N2 / N1
  final RxString currentLevel = 'n5'.obs;

  final RxBool isLoading = false.obs;

  /// Current opened lesson
  final Rxn<LessonMockTestModel> currentLesson = Rxn<LessonMockTestModel>();

  /// Total lesson cards
  final RxInt totalLessons = 25.obs;

  /// Temporary
  /// Later replace with PremiumService.
  final RxInt freeLessons = 2.obs;

  //---------------------------------------------------------
  // Premium
  //---------------------------------------------------------

  bool canAccessLesson(int lessonId) {
    return lessonId <= freeLessons.value;
  }

  //---------------------------------------------------------
  // Load Lesson
  //---------------------------------------------------------

  Future<void> loadLesson(int lessonId) async {
    try {
      isLoading.value = true;

      currentLesson.value = await _repository.loadLesson(
        level: currentLevel.value,
        lessonId: lessonId,
      );
    } finally {
      isLoading.value = false;
    }
  }

  //---------------------------------------------------------
  // Change Level
  //---------------------------------------------------------

  void changeLevel(String level) {
    currentLevel.value = level;
  }

  //---------------------------------------------------------
  // Clear
  //---------------------------------------------------------

  void clearLesson() {
    currentLesson.value = null;
  }

  //---------------------------------------------------------
  // Lesson Card Tap
  //---------------------------------------------------------

  Future<bool> openLesson(int lessonId) async {
    if (!canAccessLesson(lessonId)) {
      return false;
    }

    await loadLesson(lessonId);

    return true;
  }
}