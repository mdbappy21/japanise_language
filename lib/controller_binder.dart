import 'package:get/get.dart';
import 'package:japanise_language/chatbot/controllers/chatbot_controller.dart';
import 'package:japanise_language/chatbot/repositories/chatbot_repository.dart';
import 'package:japanise_language/chatbot/services/gemini_service.dart';
import 'package:japanise_language/chatbot/services/gemini_service_implementation.dart';
import 'package:japanise_language/data/services/kana_svg_service.dart';
import 'package:japanise_language/data/services/kana_tts_service.dart';
import 'package:japanise_language/data/utils/kana_repository.dart';
import 'package:japanise_language/data/utils/lesson_mock_test_repository.dart';
import 'package:japanise_language/data/utils/reading_repository.dart';
import 'package:japanise_language/data/utils/verb_repository.dart';
import 'package:japanise_language/presentation/state_holders/grammar_controller.dart';
import 'package:japanise_language/presentation/state_holders/home/splash_controller.dart';
import 'package:japanise_language/presentation/state_holders/kana_animation_controller.dart';
import 'package:japanise_language/presentation/state_holders/kana_controller.dart';
import 'package:japanise_language/presentation/state_holders/kanji_day_controller.dart';
import 'package:japanise_language/presentation/state_holders/kanji_detail_controller.dart';
import 'package:japanise_language/presentation/state_holders/kanji_lesson_controller.dart';
import 'package:japanise_language/presentation/state_holders/kanji_week_controller.dart';
import 'package:japanise_language/presentation/state_holders/lesson_mock_controller.dart';
import 'package:japanise_language/presentation/state_holders/mock_exam_controller.dart';
import 'package:japanise_language/presentation/state_holders/profile/profile_controller.dart';
import 'package:japanise_language/presentation/state_holders/reading_controller.dart';
import 'package:japanise_language/presentation/state_holders/verb_controller.dart';
import 'package:japanise_language/presentation/state_holders/vocabulary_controller.dart';
import 'package:japanise_language/data/utils/grammar_repository.dart';
import 'package:japanise_language/data/utils/kanji_repository.dart';
import 'package:japanise_language/data/utils/vocabulary_repository.dart';

import 'data/services/asset_service.dart';

class ControllerBinder extends Bindings {
  @override
  void dependencies() {

    Get.lazyPut(() => SplashController(), fenix: true);
    Get.lazyPut(() => ProfileController(), fenix: true);

    Get.put(const AssetService(), permanent: true);


    Get.lazyPut(() => KanjiRepository(Get.find()),fenix: true);
    Get.lazyPut(() => KanjiLessonController(Get.find()),fenix: true);
    Get.lazyPut(() => KanjiDetailController(Get.find()),fenix: true);
    Get.lazyPut(() => KanjiWeekController(Get.find()),fenix: true);
    Get.lazyPut(() => KanjiDayController(Get.find()),fenix: true);

    Get.lazyPut<VocabularyRepository>(() => VocabularyRepository((Get.find())),fenix: true);

    Get.lazyPut<VocabularyController>(() => VocabularyController(Get.find<VocabularyRepository>()),fenix: true);

    Get.lazyPut(() => GrammarRepository(Get.find<AssetService>()),fenix: true);

    Get.lazyPut(() => GrammarController(Get.find<GrammarRepository>()),fenix: true);

    Get.lazyPut<KanaRepository>(() => KanaRepository(Get.find<AssetService>()),fenix: true);
    Get.lazyPut<KanaController>(() => KanaController(Get.find<KanaRepository>()),fenix: true);
    Get.lazyPut<KanaTtsService>(() => KanaTtsService(),fenix: true);
    Get.lazyPut<KanaSvgService>(() => KanaSvgService(),fenix: true);
    Get.lazyPut<KanaAnimationController>(() => KanaAnimationController(),fenix: true);
    Get.lazyPut(() => VerbRepository(Get.find()),fenix:true);
    Get.lazyPut(() => VerbController(Get.find()),fenix: true);


    Get.lazyPut<LessonMockTestRepository>(() => const LessonMockTestRepository(), fenix: true,);
    Get.lazyPut<LessonMockController>(() => LessonMockController(Get.find<LessonMockTestRepository>(),), fenix: true,);
    Get.lazyPut(() => MockExamController(), fenix: true);

    Get.lazyPut<ReadingRepository>(() => ReadingRepository(), fenix: true,);
    Get.lazyPut<ReadingController>(() => ReadingController(Get.find<ReadingRepository>(),),fenix: true,);

    Get.lazyPut<GeminiService>(() => GeminiServiceImpl(),fenix: true);

    Get.lazyPut(() => ChatbotRepository(geminiService: Get.find<GeminiService>(),),fenix: true);

    Get.lazyPut(() => ChatbotController(repository: Get.find<ChatbotRepository>(),),fenix: true);

  }
}