import 'package:japanise_language/data/model/lesson_type_model.dart';

class LevelModel {
  final String level;
  final String color;
  final List<LessonTypeModel> lessons;

  LevelModel({
    required this.level,
    required this.color,
    required this.lessons,
  });

  factory LevelModel.fromJson(
      Map<String, dynamic> json) {
    return LevelModel(
      level: json['level'],
      color: json['color'],
      lessons: (json['lessons'] as List)
          .map(
            (e) => LessonTypeModel.fromJson(e),
      )
          .toList(),
    );
  }
}