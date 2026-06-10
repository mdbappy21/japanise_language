import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/ui/screens/ai_screen.dart';
import 'package:japanise_language/presentation/ui/screens/auth/sign_in_screen.dart';
import 'package:japanise_language/presentation/ui/screens/auth/wrapper.dart';
import 'package:japanise_language/presentation/ui/screens/home_screen.dart';
import 'package:japanise_language/presentation/ui/utils/app_colors.dart';
import 'package:japanise_language/presentation/state_holders/main_bottom_nav_controller.dart';

class MainBottomNavBar extends StatelessWidget {
  MainBottomNavBar({super.key});

  final MainBottomNavController controller =
  Get.put(MainBottomNavController());

  final List<Widget> _screens = [
    HomeScreen(),
    const AiScreen(),
    const Wrapper(),
    // SignInScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MainBottomNavController>(
      builder: (controller) {
        return Scaffold(
          body: Navigator(
            key: Get.nestedKey(1),
            initialRoute: '/tab-0',
            onGenerateRoute: (settings) {
              Widget page;

              if (settings.name == '/tab-1') {
                page = const AiScreen();
              } else if (settings.name == '/tab-2') {
                page = const Wrapper();
              } else {
                page = HomeScreen();
              }

              return GetPageRoute(page: () => page);
            },
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: controller.selectedIndex == -1 ? 0 : controller.selectedIndex,
            onTap: (index) {
              controller.changeIndex(index);
              Get.offAll(
                    () => _screens[index],
                id: 1,
              );
            },
            selectedItemColor: controller.selectedIndex == -1
                ? AppColors.disableIcon
                : AppColors.iconColor,
            unselectedItemColor: AppColors.disableIcon,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'হোম',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.smart_toy),
                label: 'AI',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.account_circle),
                label: 'লগইন',
              ),
            ],
          ),
        );
      },
    );
  }
}