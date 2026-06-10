import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  final GetStorage _storage = GetStorage();

  static const String _themeKey = 'theme_mode';

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  @override
  void onInit() {
    super.onInit();
    _loadTheme();
  }

  void _loadTheme() {
    final String? savedTheme = _storage.read(_themeKey);

    switch (savedTheme) {
      case 'light':
        _themeMode = ThemeMode.light;
        break;

      case 'dark':
        _themeMode = ThemeMode.dark;
        break;

      default:
        _themeMode = ThemeMode.system;
    }

    Get.changeThemeMode(_themeMode);
    update();
  }

  void changeTheme(ThemeMode mode) {
    _themeMode = mode;

    if (mode == ThemeMode.light) {
      _storage.write(_themeKey, 'light');
    } else if (mode == ThemeMode.dark) {
      _storage.write(_themeKey, 'dark');
    } else {
      _storage.write(_themeKey, 'system');
    }

    Get.changeThemeMode(mode);
    update();
  }
}