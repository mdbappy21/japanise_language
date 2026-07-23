class ReadingLessonModel {
  final int id;
  final String title;
  final String level;
  final String lessonFile;

  ReadingLessonModel({
    required this.id,
    required this.title,
    required this.level,
    required this.lessonFile,
  });

  factory ReadingLessonModel.fromJson(Map<String, dynamic> json) {
    return ReadingLessonModel(
      id: json['id'],
      title: json['title'],
      level: json['difficulty'],
      lessonFile: json['lessonFile'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'level': level,
      'lessonFile': lessonFile,
    };
  }
}