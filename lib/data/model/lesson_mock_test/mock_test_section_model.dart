import 'package:japanise_language/data/model/lesson_mock_test/mock_test_question_model.dart';

class MockTestSectionModel {
  final int id;
  final String title;
  final String titleJapanese;

  final int timeLimit;
  final int questionCount;
  final int markPerQuestion;
  final int passMark;

  final String? passage;

  final List<MockTestQuestionModel> questions;

  const MockTestSectionModel({
    required this.id,
    required this.title,
    required this.titleJapanese,
    required this.timeLimit,
    required this.questionCount,
    required this.markPerQuestion,
    required this.passMark,
    this.passage,
    required this.questions,
  });

  factory MockTestSectionModel.fromJson(Map<String, dynamic> json) {
    return MockTestSectionModel(
      id: json['id'],
      title: json['title'],
      titleJapanese: json['titleJapanese'],
      timeLimit: json['timeLimit'],
      questionCount: json['questionCount'],
      markPerQuestion: json['markPerQuestion'],
      passMark: json['passMark'],
      passage: json['passage'],
      questions: (json['questions'] as List)
          .map((e) => MockTestQuestionModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'titleJapanese': titleJapanese,
      'timeLimit': timeLimit,
      'questionCount': questionCount,
      'markPerQuestion': markPerQuestion,
      'passMark': passMark,
      'passage': passage,
      'questions': questions.map((e) => e.toJson()).toList(),
    };
  }
}