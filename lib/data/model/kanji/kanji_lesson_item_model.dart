class KanjiLessonItemModel {
  final int id;
  final String title;
  final int startKanji;
  final int endKanji;
  final int kanjiCount;
  final bool locked;
  final String file;

  KanjiLessonItemModel({
    required this.id,
    required this.title,
    required this.startKanji,
    required this.endKanji,
    required this.kanjiCount,
    required this.locked,
    required this.file,
  });

  factory KanjiLessonItemModel.fromJson(Map<String, dynamic> json) {
    return KanjiLessonItemModel(
      id: json['id'],
      title: json['title'],
      startKanji: json['startKanji'],
      endKanji: json['endKanji'],
      kanjiCount: json['kanjiCount'],
      locked: json['locked'],
      file: json['file'],
    );
  }
}