import 'package:get/get.dart';
import 'package:japanise_language/data/model/lesson_type_model.dart';
import 'package:japanise_language/data/model/level_model.dart';
import 'package:japanise_language/presentation/ui/screens/kanji/kanji_lesson_screen.dart';

class LessonNavigator {
  LessonNavigator._();

  static void open({
    required LevelModel level,
    required LessonTypeModel lesson,
  }) {
    print("Lesson Title: '${lesson.title}'");
    switch (lesson.title.toLowerCase()) {
      case 'কাঞ্জি':
        Get.to(() => KanjiLessonScreen(level: level.level),
        );
        break;

      case 'শব্দভাণ্ডার':
      // Get.to(() => VocabularyLessonScreen(level: level.level));
        break;

      case 'ব্যাকরণ':
      // Get.to(() => GrammarLessonScreen(level: level.level));
        break;

      case 'গ্রুপ ভার্ব':
      // Get.to(() => ReadingLessonScreen(level: level.level));
        break;

      case 'লেসন মকটেস্ট':
      // Get.to(() => ListeningLessonScreen(level: level.level));
        break;

      case 'Reading':
        break;

      case 'Listening':
        break;

      case 'Listening Test':
        break;

      default:
        Get.snackbar(
          'Coming Soon',
          '${lesson.title} is under development.',
        );
    }
  }
}