import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/state_holders/theme/theme_controller.dart';
import 'package:japanise_language/presentation/ui/screens/auth/wrapper.dart';
import 'package:japanise_language/presentation/ui/screens/profile_screen.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      builder: (themeController) {
        return AppBar(
          centerTitle: true,
          title: const Text('BD Japanese'),

          actions: [
            IconButton(
              onPressed: () {
                themeController.changeTheme(
                  Get.isDarkMode ? ThemeMode.light : ThemeMode.dark,
                );
              },
              icon: Icon(Get.isDarkMode ? Icons.dark_mode : Icons.light_mode),
            ),

            IconButton(
              onPressed: () {
                Get.to(() => const Wrapper());
              },
              icon: const Icon(Icons.account_circle),
            ),

            const SizedBox(width: 8),
          ],
        );
      },
    );
  }
}
