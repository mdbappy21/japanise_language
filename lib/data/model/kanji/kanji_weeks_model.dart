class KanjiWeekItemModel {
  final int week;

  final String title;

  final String theme;
  final String themeEn;
  final String themeBn;

  final int lessonCount;
  final int kanjiCount;

  final String file;

  KanjiWeekItemModel({
    required this.week,
    required this.title,
    required this.theme,
    required this.themeEn,
    required this.themeBn,
    required this.lessonCount,
    required this.kanjiCount,
    required this.file,
  });

  factory KanjiWeekItemModel.fromJson(Map<String, dynamic> json) {
    return KanjiWeekItemModel(
      week: json['week'] ?? 0,
      title: json['title'] ?? '',
      theme: json['theme'] ?? '',
      themeEn: json['themeEn'] ?? '',
      themeBn: json['themeBn'] ?? '',
      lessonCount: json['lessonCount'] ?? 0,
      kanjiCount: json['kanjiCount'] ?? 0,
      file: json['file'] ?? '',
    );
  }
}

class KanjiWeeksModel {
  final String jlptLevel;

  final int totalWeeks;
  final int totalLessons;
  final int totalKanji;
  final int practiceDays;

  final List<KanjiWeekItemModel> weeks;

  KanjiWeeksModel({
    required this.jlptLevel,
    required this.totalWeeks,
    required this.totalLessons,
    required this.totalKanji,
    required this.practiceDays,
    required this.weeks,
  });

  factory KanjiWeeksModel.fromJson(Map<String, dynamic> json) {
    return KanjiWeeksModel(
      jlptLevel: json['jlptLevel'] ?? '',
      totalWeeks: json['totalWeeks'] ?? 0,
      totalLessons: json['totalLessons'] ?? 0,
      totalKanji: json['totalKanji'] ?? 0,
      practiceDays: json['practiceDays'] ?? 0,
      weeks: (json['weeks'] as List<dynamic>? ?? [])
          .map((e) => KanjiWeekItemModel.fromJson(e))
          .toList(),
    );
  }
}