class KanjiDayModel {
  final int lessonId;
  final int day;

  final String title;
  final String titleEn;
  final String titleBn;

  final int kanjiStart;
  final int kanjiEnd;
  final int kanjiCount;

  final String file;

  KanjiDayModel({
    required this.lessonId,
    required this.day,
    required this.title,
    required this.titleEn,
    required this.titleBn,
    required this.kanjiStart,
    required this.kanjiEnd,
    required this.kanjiCount,
    required this.file,
  });

  factory KanjiDayModel.fromJson(Map<String, dynamic> json) {
    return KanjiDayModel(
      lessonId: json['lessonId'] ?? 0,
      day: json['day'] ?? 0,
      title: json['title'] ?? '',
      titleEn: json['titleEn'] ?? '',
      titleBn: json['titleBn'] ?? '',
      kanjiStart: json['kanjiStart'] ?? 0,
      kanjiEnd: json['kanjiEnd'] ?? 0,
      kanjiCount: json['kanjiCount'] ?? 0,
      file: json['file'] ?? '',
    );
  }
}