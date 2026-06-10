import 'package:get/get.dart';

class MainBottomNavController extends GetxController {
  int selectedIndex = 0;

  void changeIndex(int index) {
    selectedIndex = index;
    update();
  }

  void moveToTab(int index) {
    selectedIndex = index;
    update();

    Get.offAllNamed(
      '/tab-$index',
      id: 1,
    );
  }

  void disableSelection() {
    selectedIndex = -1;
    update();
  }
}