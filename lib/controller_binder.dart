import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/home/splash_controller.dart';
import 'package:japanise_language/presentation/state_holders/kanji_detail_controller.dart';
import 'package:japanise_language/presentation/state_holders/kanji_lesson_controller.dart';
import 'package:japanise_language/presentation/state_holders/profile/profile_controller.dart';
import 'package:japanise_language/repository/kanji_repository.dart';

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

  }
}