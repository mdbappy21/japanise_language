class VocabularyWeekInfo {
  final String level;
  final int week;
  final String title;
  final String theme;
  final String themeEn;
  final String themeBn;
  final String file;

  VocabularyWeekInfo({
    required this.level,
    required this.week,
    required this.title,
    required this.theme,
    required this.themeEn,
    required this.themeBn,
    required this.file,
  });

  factory VocabularyWeekInfo.fromJson(
      Map<String, dynamic> json,
      String level,
      ) {
    return VocabularyWeekInfo(
      level: level.toLowerCase(),
      week: json['week'] ?? 0,
      title: json['title'] ?? '',
      theme: json['theme'] ?? '',
      themeEn: json['themeEn'] ?? '',
      themeBn: json['themeBn'] ?? '',
      file: json['file'] ?? '',
    );
  }
}