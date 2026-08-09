import 'package:get/get.dart';
import 'package:japanise_language/data/model/lesson_type_model.dart';
import 'package:japanise_language/data/model/level_model.dart';
import 'package:japanise_language/presentation/state_holders/lesson_mock_controller.dart';

import 'package:japanise_language/presentation/state_holders/vocabulary_controller.dart';
import 'package:japanise_language/presentation/state_holders/grammar_controller.dart';
import 'package:japanise_language/presentation/ui/screens/grammar/grammar_lesson_screen.dart';
import 'package:japanise_language/presentation/ui/screens/kana_screen.dart';

import 'package:japanise_language/presentation/ui/screens/kanji/kanji_lesson_screen.dart';
import 'package:japanise_language/presentation/ui/screens/kanji/kanji_week_screen.dart';
import 'package:japanise_language/presentation/ui/screens/lesson_mock_test/lesson_mock_screen.dart';
import 'package:japanise_language/presentation/ui/screens/reading/reading_screen.dart';
import 'package:japanise_language/presentation/ui/screens/verb_screen.dart';
import 'package:japanise_language/presentation/ui/screens/vocabulary/vocabulary_lessons_screen.dart';
import 'package:japanise_language/presentation/ui/screens/vocabulary/vocabulary_week_screen.dart';

class LessonNavigator {
  LessonNavigator._();

  static Future<void> open({required LevelModel level, required LessonTypeModel lesson,}) async {
    final title = lesson.title.trim();

    switch (title) {
      case 'হিরাগানা':
        Get.to(() => const KanaScreen(alphabet: 'hiragana'));
        break;

      case 'কাতাকানা':
        Get.to(() => const KanaScreen(alphabet: 'katakana'));
        break;

      case 'কাঞ্জি':
        final currentLevel = level.level.toLowerCase();

        if (currentLevel == 'n5' || currentLevel == 'n4') {
          Get.to(() => KanjiLessonScreen(level: level.level));
        } else {
          Get.to(() => KanjiWeekScreen(level: level.level));
        }
        break;

      case 'শব্দভাণ্ডার':
        final currentLevel = level.level.toLowerCase();

        if (currentLevel == 'n5' || currentLevel == 'n4') {
          await Get.find<VocabularyController>()
              .loadLessons(level: currentLevel);

          Get.to(() => VocabularyLessonsScreen(level: level.level,));
        } else {
          await Get.find<VocabularyController>()
              .loadWeeks(level: currentLevel);

          Get.to(() => VocabularyWeekScreen(level: level.level));
        }
        break;

      case 'ব্যাকরণ':
        await Get.find<GrammarController>().loadLessons(level.level.toLowerCase(),);
        Get.to(() => GrammarLessonsScreen(level: level.level));
        break;

      case 'গ্রুপ ভার্ব':
        Get.to(() => const VerbScreen());
        break;

      case 'লেসন মকটেস্ট':
        final controller = Get.find<LessonMockController>();
        controller.changeLevel(level.level.toLowerCase());
        Get.to(() => const LessonMockScreen());
        break;

      case 'Reading':
        Get.to(() => ReadingScreen(level: level.level.toLowerCase()));
        break;

      case 'Listening':
        Get.snackbar('Coming Soon', 'Listening module is under development.');
        break;

      case 'Listening Test':
        Get.snackbar('Coming Soon', 'Listening Test module is under development.',);
        break;

      default:
        Get.snackbar('Coming Soon', '${lesson.title} is under development.');
    }
  }
}