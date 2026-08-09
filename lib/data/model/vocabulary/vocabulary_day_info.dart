class VocabularyDayInfo {
  final String level;
  final int week;
  final int day;
  final String title;
  final String file;

  VocabularyDayInfo({
    required this.level,
    required this.week,
    required this.day,
    required this.title,
    required this.file,
  });

  factory VocabularyDayInfo.fromJson(
      Map<String, dynamic> json,
      String level,
      int week,
      ) {
    return VocabularyDayInfo(
      level: level.toLowerCase(),
      week: week,
      day: json['day'] ?? 0,
      title: json['title'] ?? '',
      file: json['file'] ?? '',
    );
  }
}