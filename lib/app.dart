import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/controller_binder.dart';
import 'package:japanise_language/presentation/state_holders/theme/theme_controller.dart';
import 'package:japanise_language/presentation/ui/screens/splash_screen.dart';
import 'package:japanise_language/presentation/ui/utils/app_theme.dart';

class JapaniseLanguage extends StatelessWidget {
  const JapaniseLanguage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      initialBinding: ControllerBinder(),

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,

      themeMode: Get.find<ThemeController>().themeMode,

      home: const SplashScreen(),
    );
  }
}