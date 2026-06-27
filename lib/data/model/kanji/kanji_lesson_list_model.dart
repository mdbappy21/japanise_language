import 'package:japanise_language/data/model/kanji/kanji_lesson_item_model.dart';

class KanjiLessonListModel {
  final String level;
  final int totalKanji;
  final int totalLessons;
  final int kanjiPerLesson;
  final int defaultUnlockedLessons;

  final List<KanjiLessonItemModel> lessons;

  KanjiLessonListModel({
    required this.level,
    required this.totalKanji,
    required this.totalLessons,
    required this.kanjiPerLesson,
    required this.defaultUnlockedLessons,
    required this.lessons,
  });

  factory KanjiLessonListModel.fromJson(Map<String, dynamic> json) {
    return KanjiLessonListModel(
      level: json['level'],
      totalKanji: json['totalKanji'],
      totalLessons: json['totalLessons'],
      kanjiPerLesson: json['kanjiPerLesson'],
      defaultUnlockedLessons: json['defaultUnlockedLessons'],
      lessons: (json['lessons'] as List)
          .map((e) => KanjiLessonItemModel.fromJson(e))
          .toList(),
    );
  }
}