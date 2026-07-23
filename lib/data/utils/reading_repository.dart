import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:japanise_language/data/model/reading/reading_detail_model.dart';
import 'package:japanise_language/data/model/reading/reading_lesson_model.dart';


class ReadingRepository extends GetxService {
  /// Load all reading lessons
  Future<List<ReadingLessonModel>> loadLessons({
    required String level,
  }) async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/json/$level/reading/reading_lessons.json',
      );

      final List<dynamic> jsonData = json.decode(jsonString);

      return jsonData
          .map((e) => ReadingLessonModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('Failed to load reading lessons: $e');
    }
  }

  /// Load a single reading lesson
  Future<ReadingDetailModel> loadLesson({
    required String level,
    required String lessonFile,
  }) async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/json/$level/reading/$lessonFile',
      );

      final Map<String, dynamic> jsonData = json.decode(jsonString);

      return ReadingDetailModel.fromJson(jsonData);
    } catch (e) {
      throw Exception('Failed to load reading lesson: $e');
    }
  }
}