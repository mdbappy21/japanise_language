import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:japanise_language/presentation/ui/widgets/main_bottom_nav_bar.dart';

class JapaniseLanguage extends StatelessWidget {
  const JapaniseLanguage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme:_lightThemeData(),
      home: MainBottomNavBar(),
    );
  }


  ThemeData _lightThemeData() => ThemeData(
    brightness: Brightness.light,

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red.shade900,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        fixedSize: const Size(double.maxFinite, 40),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: _outlineInputBorder(),
      enabledBorder: _outlineInputBorder(Colors.blue),
      focusedBorder: _outlineInputBorder(Colors.teal),
      errorBorder: _outlineInputBorder(Colors.red),
      hintStyle: const TextStyle(fontWeight: FontWeight.w400),
    ),


  );

  OutlineInputBorder _outlineInputBorder([Color? color]) {
    return OutlineInputBorder(
      borderSide: BorderSide(color: color ?? Colors.blue, width: 1.2),
      borderRadius: BorderRadius.circular(8),
    );
  }
}