import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/home/splash_controller.dart';
import 'package:japanise_language/presentation/state_holders/profile/profile_controller.dart';

class ControllerBinder extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(()=>SplashController,fenix: true);
    Get.lazyPut(()=>ProfileController,fenix: true);

  }
}