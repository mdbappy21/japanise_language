import 'package:japanise_language/data/model/vocabulary/vocabulary_word_model.dart';

class VocabularyLessonModel {
  final int id;
  final int lesson;
  final String title;
  final List<VocabularyWordModel> words;

  VocabularyLessonModel({
    required this.id,
    required this.lesson,
    required this.title,
    required this.words,
  });

  factory VocabularyLessonModel.fromJson(Map<String, dynamic> json) {
    return VocabularyLessonModel(
      id: json['id'],
      lesson: json['lesson'],
      title: json['title'],
      words: (json['words'] as List)
          .map((e) => VocabularyWordModel.fromJson(e))
          .toList(),
    );
  }
}