class MockTestQuestionModel {
  final int id;

  final String question;

  final List<String> options;

  final int correctAnswer;

  final String explanation;

  const MockTestQuestionModel({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
  });

  factory MockTestQuestionModel.fromJson(Map<String, dynamic> json) {
    return MockTestQuestionModel(
      id: json['id'],
      question: json['question'],
      options: List<String>.from(json['options']),
      correctAnswer: json['correctAnswer'],
      explanation: json['explanation'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'options': options,
      'correctAnswer': correctAnswer,
      'explanation': explanation,
    };
  }
}