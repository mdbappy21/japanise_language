import 'dart:convert';

import 'package:flutter/services.dart';

class AssetService {
  const AssetService();

  Future<Map<String, dynamic>> loadJson(String path) async {
    final jsonString = await rootBundle.loadString(path);
    return json.decode(jsonString);
  }

  Future<List<dynamic>> loadJsonList(String path) async {
    final jsonString = await rootBundle.loadString(path);
    return json.decode(jsonString);
  }
}