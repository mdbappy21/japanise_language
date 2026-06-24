class VocabularyLessonInfo {
  final String level;
  final int id;
  final int lesson;
  final String title;
  final String subtitle;
  final String file;

  VocabularyLessonInfo({
    required this.level,
    required this.id,
    required this.lesson,
    required this.title,
    required this.subtitle,
    required this.file,
  });

  factory VocabularyLessonInfo.fromJson(
      Map<String, dynamic> json,
      String level,
      ) {
    return VocabularyLessonInfo(
      level: level.toLowerCase(),
      id: json["id"],
      lesson: json["lesson"],
      title: json["title"],
      subtitle: json["subtitle"],
      file: json["file"],
    );
  }
}