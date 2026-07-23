class ReadingDetailModel {
  final int id;
  final String title;
  final String level;
  final String estimatedReadingTime;
  final String japanese;
  final String bangla;

  ReadingDetailModel({
    required this.id,
    required this.title,
    required this.level,
    required this.estimatedReadingTime,
    required this.japanese,
    required this.bangla,
  });

  factory ReadingDetailModel.fromJson(Map<String, dynamic> json) {
    return ReadingDetailModel(
      id: json['id'],
      title: json['title'],
      level: json['level'],
      estimatedReadingTime: json['estimatedReadingTime'],
      japanese: json['japanese'],
      bangla: json['bangla'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'level': level,
      'estimatedReadingTime': estimatedReadingTime,
      'japanese': japanese,
      'bangla': bangla,
    };
  }
}