class GrammarLessonInfoModel {
  final int id;
  final int lesson;
  final String title;
  final String subtitle;
  final String file;

  GrammarLessonInfoModel({
    required this.id,
    required this.lesson,
    required this.title,
    required this.subtitle,
    required this.file,
  });

  factory GrammarLessonInfoModel.fromJson(
      Map<String, dynamic> json) {
    return GrammarLessonInfoModel(
      id: json['id'],
      lesson: json['lesson'],
      title: json['title'],
      subtitle: json['subtitle'],
      file: json['file'],
    );
  }
}