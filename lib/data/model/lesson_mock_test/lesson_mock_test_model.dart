import 'package:japanise_language/data/model/lesson_mock_test/mock_test_section_model.dart';

class LessonMockTestModel {
  final int lessonId;
  final String title;
  final int totalMarks;
  final int overallPassMark;
  final List<MockTestSectionModel> sections;

  const LessonMockTestModel({
    required this.lessonId,
    required this.title,
    required this.totalMarks,
    required this.overallPassMark,
    required this.sections,
  });

  factory LessonMockTestModel.fromJson(Map<String, dynamic> json) {
    return LessonMockTestModel(
      lessonId: json['lessonId'],
      title: json['title'],
      totalMarks: json['totalMarks'],
      overallPassMark: json['overallPassMark'],
      sections: (json['sections'] as List)
          .map((e) => MockTestSectionModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lessonId': lessonId,
      'title': title,
      'totalMarks': totalMarks,
      'overallPassMark': overallPassMark,
      'sections': sections.map((e) => e.toJson()).toList(),
    };
  }
}