import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:japanise_language/data/model/level_model.dart';

class JsonService {
  static Future<LevelModel> loadLevel(String level) async {
    final jsonString = await rootBundle.loadString(
      'assets/json/${level.toLowerCase()}/lesson_types.json',
    );

    return LevelModel.fromJson(jsonDecode(jsonString));
  }
}
