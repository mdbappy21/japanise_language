import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:japanise_language/data/model/lesson_mock_test/lesson_mock_test_model.dart';


class LessonMockTestRepository {
  const LessonMockTestRepository();

  /// Load one lesson mock test
  Future<LessonMockTestModel> loadLesson({
    required String level,
    required int lessonId,
  }) async {
    try {
      final lesson =
      lessonId.toString().padLeft(2, '0');

      final path =
          'assets/json/$level/lesson_mock_test/lesson_$lesson.json';

      final jsonString =
      await rootBundle.loadString(path);

      final jsonData =
      jsonDecode(jsonString);

      return LessonMockTestModel.fromJson(jsonData);
    } catch (e) {
      throw Exception(
        'Failed to load lesson mock test: $e',
      );
    }
  }

  /// Check whether a lesson json exists.
  Future<bool> lessonExists({
    required String level,
    required int lessonId,
  }) async {
    try {
      await loadLesson(
        level: level,
        lessonId: lessonId,
      );

      return true;
    } catch (_) {
      return false;
    }
  }

  /// Count available lesson json files.
  Future<int> totalLessons(
      String level,
      ) async {
    int count = 0;

    for (int i = 1; i <= 25; i++) {
      final exists = await lessonExists(
        level: level,
        lessonId: i,
      );

      if (exists) {
        count++;
      }
    }

    return count;
  }
}