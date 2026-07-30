class ChatReferenceModel {
  final String type;

  final String level;

  final String lesson;

  final String title;

  final Map<String, dynamic> data;

  const ChatReferenceModel({
    required this.type,
    required this.level,
    required this.lesson,
    required this.title,
    required this.data,
  });

  factory ChatReferenceModel.fromJson(Map<String, dynamic> json) {
    return ChatReferenceModel(
      type: json['type'],
      level: json['level'],
      lesson: json['lesson'],
      title: json['title'],
      data: Map<String, dynamic>.from(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'level': level,
      'lesson': lesson,
      'title': title,
      'data': data,
    };
  }
}
