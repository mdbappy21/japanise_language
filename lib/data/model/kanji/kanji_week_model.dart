import 'kanji_day_model.dart';

class KanjiWeekModel {
  final int week;
  final String title;

  final String theme;
  final String themeEn;
  final String themeBn;

  final String jlptLevel;

  final int totalDays;
  final int totalKanji;

  final List<KanjiDayModel> days;

  KanjiWeekModel({
    required this.week,
    required this.title,
    required this.theme,
    required this.themeEn,
    required this.themeBn,
    required this.jlptLevel,
    required this.totalDays,
    required this.totalKanji,
    required this.days,
  });

  factory KanjiWeekModel.fromJson(Map<String, dynamic> json) {
    return KanjiWeekModel(
      week: json['week'] ?? 0,
      title: json['title'] ?? '',
      theme: json['theme'] ?? '',
      themeEn: json['themeEn'] ?? '',
      themeBn: json['themeBn'] ?? '',
      jlptLevel: json['jlptLevel'] ?? '',
      totalDays: json['totalDays'] ?? 0,
      totalKanji: json['totalKanji'] ?? 0,
      days: (json['days'] as List<dynamic>? ?? [])
          .map((e) => KanjiDayModel.fromJson(e))
          .toList(),
    );
  }
}