import 'package:japanise_language/data/model/kanji/kanji_model.dart';

class KanjiLessonModel {
  final int lessonId;
  final String title;

  // N3 fields
  final int week;
  final int day;
  final String theme;
  final String themeEn;
  final String themeBn;
  final String jlptLevel;

  final List<KanjiModel> kanjis;

  KanjiLessonModel({
    required this.lessonId,
    required this.title,
    required this.kanjis,

    this.week = 0,
    this.day = 0,
    this.theme = '',
    this.themeEn = '',
    this.themeBn = '',
    this.jlptLevel = '',
  });

  factory KanjiLessonModel.fromJson(Map<String, dynamic> json) {
    return KanjiLessonModel(
      lessonId: json['lessonId'] ?? 0,
      title: json['title'] ?? '',

      // N3 only (N4/N5 will use defaults)
      week: json['week'] ?? 0,
      day: json['day'] ?? 0,
      theme: json['theme'] ?? '',
      themeEn: json['themeEn'] ?? '',
      themeBn: json['themeBn'] ?? '',
      jlptLevel: json['jlptLevel'] ?? '',

      kanjis: (json['kanjis'] as List<dynamic>? ?? [])
          .map((e) => KanjiModel.fromJson(e))
          .toList(),
    );
  }
}